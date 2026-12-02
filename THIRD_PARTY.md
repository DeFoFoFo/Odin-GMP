# Third-party software

This repository contains bindings written in Odin, which are licensed under the terms in [`LICENSE`](LICENSE).
The prebuilt libraries in [`gmp/lib/`](gmp/lib/) are **not** covered by that license: they are builds of GMP,
described below.

## GMP (GNU Multiple Precision Arithmetic Library)

| | |
|---|---|
| Version | 6.3.0 |
| Website | https://gmplib.org |
| Source | https://gmplib.org/download/gmp/gmp-6.3.0.tar.xz |
| Copyright | The Free Software Foundation, Inc. and the GMP contributors (see the notices in the GMP source distribution) |
| License | GNU Lesser General Public License v3 **or** GNU General Public License v2, at your option |
| Used as | Prebuilt static libraries in `lib/` (`libgmp_<os>_<arch>.a`, or `.lib` on Windows) |

The full license texts are included in this repository:

- [`gmp/licenses/COPYING.LESSERv3`](gmp/licenses/COPYING.LESSERv3): GNU LGPL v3
- [`gmp/licenses/COPYINGv3`](gmp/licenses/COPYINGv3): GNU GPL v3 (referenced by the LGPL v3)

GMP is offered under either the LGPL v3 or the GPL v2. This repository applies the LGPL v3 to the
libraries it distributes.

### The libraries in `lib/` are unmodified GMP

The files in `lib/` are built from the unmodified GMP 6.3.0 source by [`gmp/build_gmp.sh`](gmp/build_gmp.sh).
No GMP source code is changed.

Build configuration:

The exact build environment for each shipped archive (fill in before release):

| Archive | Compiler | Configure flags |
|---|---|---|
| `libgmp_linux_amd64.a` | gcc | --enable-static --disable-shared CFLAGS="-O2 -std=c17" --enable-fat |
| `libgmp_darwin_amd64.a` | | |
| `libgmp_darwin_arm64.a` | | |
| `libgmp_windows_amd64.lib` | clang (winget LLVM.LLVM) | --enable-static --disable-shared --enable-fat CC="clang --target=x86_64-pc-windows-msvc" |

### Rebuilding the libraries

To produce your own copy of any archive from the original source, run `build_gmp.sh` on the
target platform. On Windows, run it from an MSYS2 UCRT64 or CLANG64 shell. It downloads the
GMP source from the URL above, builds it with the options listed here, and writes the result to `lib/`.

### Using a different GMP instead

If you would rather not use the bundled static libraries, build with `-define:USE_SYSTEM_GMP=true`.
The bindings then link against a GMP installed on your system (for example from your distribution
or from Homebrew), which you can update or replace independently.

### Notice for programs that statically link `lib/`

If you distribute a program that statically links one of the archives from `lib/`, the LGPL
applies to the GMP code inside your program. In summary, you must:

- include the GMP license notice and the LGPL v3 text with your program,
- give recipients access to the GMP source (the URL above is sufficient for the unmodified source), and
- allow recipients to replace the GMP in your program with a modified version, which for a static
  link means providing the means to relink it (such as your program's object files or source).

This is a summary and not legal advice. Read the license text in
[`gmp/licenses/COPYING.LESSERv3`](gmp/licenses/COPYING.LESSERv3) for the actual terms, and
consult a lawyer if your situation is not clear.
