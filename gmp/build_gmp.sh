#!/usr/bin/env bash
#
# Builds a static GMP archive for the current machine and places it at
# lib/libgmp_<os>_<arch>.<ext>, which is the filename the Odin bindings expect.
#
# Windows: run this from an MSYS2 UCRT64 (or CLANG64) shell, not from plain
#          cmd/PowerShell, Git Bash, WSL or Cygwin. Install the tools once with:
#          pacman -S make m4 diffutils tar xz curl mingw-w64-ucrt-x86_64-gcc
#
# Linux:   for maximum glibc compatibility, build inside an older distro
#          (for example an Ubuntu LTS or Debian stable container).
#
# This script builds for the machine it runs on. It does not cross-compile.
set -euo pipefail

VERSION="6.3.0"
RELEASE="https://gmplib.org/download/gmp/gmp-$VERSION.tar.xz"

cd "$(dirname "$0")"
SCRIPT_DIR="$(pwd)"

# Detect the target. These strings must match Odin's ODIN_OS_STRING and
# ODIN_ARCH_STRING, and EXT must match LIB_EXT in the Odin source.
case "$(uname -s)" in
Darwin) OS="darwin" ;;
Linux) OS="linux" ;;
FreeBSD) OS="freebsd" ;;
OpenBSD) OS="openbsd" ;;
NetBSD) OS="netbsd" ;;
MSYS* | MINGW*) OS="windows" ;;
CYGWIN*)
	echo "Cygwin links against the Cygwin runtime, which Odin can't use." >&2
	echo "Use an MSYS2 UCRT64 or CLANG64 shell instead." >&2
	exit 1
	;;
*)
	echo "Unsupported OS: $(uname -s)" >&2
	exit 1
	;;
esac

case "$(uname -m)" in
x86_64 | amd64) ARCH="amd64" ;;
arm64 | aarch64) ARCH="arm64" ;;
i386 | i686) ARCH="i386" ;;
armv*) ARCH="arm32" ;;
riscv64) ARCH="riscv64" ;;
*)
	echo "Unsupported architecture: $(uname -m)" >&2
	exit 1
	;;
esac

if [ "$OS" = "windows" ]; then
	EXT="lib"
else
	EXT="a"
fi

OUT="$SCRIPT_DIR/lib/libgmp_${OS}_${ARCH}.${EXT}"

# On Windows the MSYS2 environment matters: the plain "MSYS" shell builds
# against the MSYS runtime, which is not what Odin links against.
if [ "$OS" = "windows" ]; then
	case "${MSYSTEM:-}" in
	UCRT64 | CLANG64 | CLANGARM64 | MINGW64 | MINGW32 | CLANG32) ;;
	*)
		echo "Run this from an MSYS2 UCRT64 or CLANG64 shell (MSYSTEM is '${MSYSTEM:-unset}')." >&2
		exit 1
		;;
	esac
fi

# Check build requirements up front so failures are readable.
missing=()
for tool in curl tar xz make m4; do
	command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
done
command -v "${CC:-cc}" >/dev/null 2>&1 || command -v gcc >/dev/null 2>&1 || command -v clang >/dev/null 2>&1 || missing+=("a C compiler")
if [ "${#missing[@]}" -gt 0 ]; then
	echo "Missing required tools: ${missing[*]}" >&2
	exit 1
fi

# Configure flags, see https://gmplib.org/manual/Build-Options.html for reference.
# configure doesn't work unless you specify C17
FLAGS=(CFLAGS="-O2 -std=c17" --enable-static --disable-shared)

# Fat binaries: GMP picks the best assembly for the CPU at runtime, so the
# archive runs on any x86 CPU instead of only ones as new as the build machine.
# Only exists for x86 (and PowerPC), so it must not be passed on arm64.

# if [ "$ARCH" = "amd64" ] || [ "$ARCH" = "i386" ]; then
# 	FLAGS+=(--enable-fat)
# fi

# macOS: don't depend on a newer macOS than users have.
if [ "$OS" = "darwin" ]; then
	if [ "$ARCH" = "arm64" ]; then
		export MACOSX_DEPLOYMENT_TARGET="${MACOSX_DEPLOYMENT_TARGET:-11.0}"
	else
		export MACOSX_DEPLOYMENT_TARGET="${MACOSX_DEPLOYMENT_TARGET:-10.13}"
	fi
fi

# Build in a temporary directory that is always cleaned up
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

JOBS="$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 1)"

echo "Building GMP $VERSION for ${OS}_${ARCH}"
echo "Configure flags: ${FLAGS[*]}"

cd "$WORK_DIR"
curl -fSL -O "$RELEASE"
tar -xJf "gmp-$VERSION.tar.xz"
cd "gmp-$VERSION"

./configure "${FLAGS[@]}"
make -j"$JOBS"
make check -j"$JOBS"

if [ "$OS" = "windows" ]; then
	if [ "$ARCH" != "amd64" ]; then
		echo "Warning: the Windows link shim is only written for amd64." >&2
	else
		SHIM_CC="${CC:-}"
		if [ -z "$SHIM_CC" ]; then
			if command -v gcc >/dev/null 2>&1; then SHIM_CC="gcc"; else SHIM_CC="clang"; fi
		fi

		cat >msvc_link_shim.c <<'EOF'
#include <stdio.h>
#include <stdarg.h>

__asm__(
	".text\n"
	".globl ___chkstk_ms\n"
	"___chkstk_ms:\n"
	"\tjmp __chkstk\n");

extern int __stdio_common_vfprintf(unsigned long long options, FILE *stream,
                                   const char *format, void *locale, va_list args);

int __mingw_fprintf(FILE *stream, const char *format, ...)
{
	va_list args;
	va_start(args, format);
	int result = __stdio_common_vfprintf(0, stream, format, NULL, args);
	va_end(args);
	return result;
}
EOF
		"$SHIM_CC" -O2 -D__USE_MINGW_ANSI_STDIO=0 -c msvc_link_shim.c -o msvc_link_shim.o
		"${AR:-ar}" rs .libs/libgmp.a msvc_link_shim.o
	fi
fi

# Install the archive into lib/
mkdir -p "$SCRIPT_DIR/lib"

if [ -f .libs/libgmp.a ]; then
	cp .libs/libgmp.a "$OUT"
elif [ -f .libs/gmp.lib ]; then
	# Only produced when configured to build with MSVC's cl/lib.exe
	cp .libs/gmp.lib "$OUT"
else
	echo "Could not find the built archive in .libs/" >&2
	exit 1
fi

echo "Built $OUT"
