# gmp-odin: Odin bindings for the GMP library

GMP or GNU MP (GNU multiple precision arithmetic library), allows calculating arbitrarily large integers and rationals, as well as arbitrarily precise floating point numbers.

For more information on how to use GNU MP, please refer to the documentation.
It is composed from the file doc/gmp.texi, and can be displayed on the screen
or printed.

> Use - info -f doc/gmp.texi to display it in your terminal

## Getting started

Simply copy the gmp folder inside your project and include gmp.

All numbers need to be initialized by appropriate init functions and cleared using clear functions.

Integer functions are labeled as z_..., Rational functions as q_... and Float functions as f_....

You can look into the examples folder for basic usage demonstration.

## Building

The GMP library is best built on your own system for optimal performance

### Linux

> NOTE: You can freely modify some variables inside the script like FLAGS for your own needs

1. Go into your terminal
2. Run the build_script.sh file via ./build_script.sh
3. *Voilà*

### Windows

> NOTE: You can freely modify some variables inside the script like FLAGS for your own needs

1. Go into a UCRT64 or CLANG64 shell (MSYS2 recommended) and run:
```bash
pacman -S make m4 diffutils tar xz curl mingw-w64-ucrt-x86_64-gcc
```
2. Run the build_script.sh file via ./build_script.sh
3. *Voilà*

You can freely modify some variables inside the script like FLAGS for your own needs
