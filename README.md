# C Makefile template

A Makefile template for C projects that follow a specific [convention](#convention).

## Features

### Make all

Compile everything (except the unit tests if you have any).

```console
make
```

### Make and run

Compile and run the executable you configure with `RUN`.

```console
make run
```

### Run the tests

Compile the source code, the test code, and run the tests.

```console
make test
```

### Hot compile & run loop

Compile and run on file changes using [entr](https://github.com/eradman/entr). Hit
<kbd>q</kbd> to exit.

```console
make hot
```

### Hot compile & test loop

Compile and run all the unit tests on file changes. Hit <kbd>q</kbd> to exit.

```console
make tdd
```

### Compile flags for `clangd`

Create a `compile_flags.txt` which lists the compile flags you have set in `CFLAGS`.

```console
make compile_flags.txt
```

### Make clean

Clean up everything that was created after running `make`.

```console
make clean
```

## Config

Some variables at the top of the Makefile can be configured:

```makefile
CFLAGS = -Wall -Wextra
LDFLAGS =
LDLIBS =

RUN = main
SRC = src
OBJ = obj
BIN = bin
TEST = test
```

`CFLAGS`: Compiler flags

`LDFLAGS`: Linker flags, such as extra directories to search for libraries
(`-L/opt/homebrew/lib`).

`LDLIBS`: Libraries to link against, such as `-lm` for the math library (needed for
`math.h` functions on Linux) or `-lpthread` for threads.

`RUN`: The name of the entrypoint you want to run when calling `make run`. If it's the
code in `src/main.c` this should be `main` (the filename without extension).

`SRC`: The root directory of all source files.

`OBJ`: The directory where the intermediate `.o` and `.d` files will go.

`BIN`: The directory where the binaries / executables go.

`TEST`: The directory where the test code and the test_runner.sh script goes. The test
binaries will live in a directory `$(BIN)/$(TEST)`.

## Convention

For the `Makefile` to detect the files correctly, the `src/` directory is supposed to be
structured as follows:

```
src
├── <entrypoint>.c
├── <lib_a>
│   ├── <lib_a>.c
│   └── <lib_a>.h
└── <lib_b>
    ├── <lib_b>.c
    └── <lib_b>.h
```

And the Makefile will automatically detect the dependencies and compile everything in
steps.

It's ok to have multiple entrypoint `.c` files in the root of `src/`.

All files in `src` in this repo are just dummy files to test whether the Makefile works.

## Blog post

This [blog post](https://vanderoost.com/articles/2026/08/05/levels-of-effective-makefile-cheatsheet/) walks through the entire setup of the Makefile.

## Screencast

A full walkthrough of setting up this Makefile from scratch:

[![The 7 habits of highly effective Makefiles](https://img.youtube.com/vi/PPDyWuWz9VE/mqdefault.jpg)](https://youtu.be/PPDyWuWz9VE)
