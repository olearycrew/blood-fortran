# bfc

A Fortran compiler written in [Blood](https://github.com/anomalyco/blood). It compiles free-form
`.f90` to x86-64 Linux executables. The runtime library is written in Blood too.

    source -> lexer -> parser -> LLVM IR text -> clang -O2 + build/libfrt.a -> executable

## Build

You need x86-64 Linux, Blood 0.0.21, Clang 16 or later and GNU binutils. `bfc` compiles with Clang
and links with `cc` when there is one, which starts faster. `gfortran` is only needed for the tests. On Ubuntu 24.04:

```sh
sudo apt-get install clang gfortran

base=https://github.com/anomalyco/blood
f=blood-0.0.21-linux-x86_64.tar.gz
curl -fsSLO $base/releases/download/v0.0.21/$f
curl -fsSLO $base/releases/download/v0.0.21/SHA256SUMS.txt
curl -fsSLO https://raw.githubusercontent.com/anomalyco/blood/v0.0.21/tools/install/install.sh
echo "d04da5052614a835d88a8b8f8e6a49d1a0351bdb8d20b0428f71d397247ab53c  $f" | sha256sum -c
sh install.sh --version 0.0.21 --archive $f --checksums SHA256SUMS.txt   # into ~/.blood

./build.sh      # writes build/bfc and build/libfrt.a
./test.sh       # builds, then compares every program with gfortran
```

Blood is pre-alpha and changes quickly, so `build.sh` refuses any other version.

## Use

```sh
build/bfc examples/hello.f90 -o hello && ./hello
build/bfc FILE.f90... [-o OUT] [-S] [-O0|-O1|-O2|-O3] [--no-check]
```

`-S` writes the LLVM IR. `--no-check` drops the array and substring bounds checks, which are on by
default. Keep `libfrt.a` next to `bfc`. Give files in order, modules before the files that use them.

Errors look like `file.f90:3:7: error: 'x' has not been declared` and exit with status 1 without
leaving an executable. The compiler stops at the first one.

| Example | Shows |
| --- | --- |
| [hello](examples/hello.f90) | the smallest useful program |
| [mandelbrot](examples/mandelbrot.f90) | complex arithmetic, loops, strings |
| [linsolve](examples/linsolve.f90) | a module, a user operator, array sections, an internal procedure |
| [shapes](examples/shapes.f90) | abstract types, overriding, `select type` |
| [wordcount](examples/wordcount.f90) | reading standard input, pointers, a linked list |

## What works

- Integers of 1, 2, 4 and 8 bytes, real and complex of 4 and 8, logical, character (fixed, `len=*`,
  deferred length), derived types, implicit typing by the default rules.
- `if`, `select case`, `select type`, every `do` form including `do concurrent`, `block`,
  `associate`, `goto`, `where`, `forall`.
- Array expressions, sections, vector subscripts, allocatables with reallocation on assignment,
  pointers, constructors with implied `do`, elemental calls, and the common array intrinsics.
- Modules, internal, recursive, pure and elemental procedures, optional and keyword arguments,
  generics, user operators and assignment, procedures as arguments.
- Type extension, type-bound procedures, abstract types and `class`.
- `common`, `equivalence`, `data`, `save`.
- Formatted, list-directed and internal I/O on sequential files, `inquire`, `iostat`, `iomsg`.

## What does not

These are refused with an error, not compiled wrongly:

- Old forms: fixed-form source, `entry`, statement functions, arithmetic `if`, computed `goto`,
  alternate return, `implicit` other than `none`, `include`.
- `namelist`, unformatted, direct and stream I/O, non-advancing input, `backspace`, `endfile`.
- Submodules, C interoperability (`bind(c)`, `c_ptr`), the `ieee_*` modules,
  `execute_command_line`, coarrays.
- `class(*)`, `final`, procedure pointers, parameterized derived types, assignment of a type whose
  component has a defined assignment.
- 16-byte kinds and kind-prefixed strings.
- `maxloc` and `minloc` with `dim` above rank 1, `pad` in `reshape`, an array `shift` in `cshift`,
  pointer bounds remapping, a `dim` argument that is not constant.
- Passing an array of an extended type to a `class` array argument.

These are accepted, with a catch:

- Unit numbers above 99 fail when the program runs.
- `transfer` through a logical keeps only true or false, not the bit pattern.
- `bz` editing on input is refused when the program runs.
- `advance='no'` output combined with `T` edit descriptors can differ from gfortran.
- Allocatable components of local derived-type variables are leaked when the procedure returns.
- `random_number` gives a different sequence from gfortran.
- A `data` statement is written out element by element, so huge ones compile very slowly.
- Not every constraint of the standard is checked, so some invalid programs compile.

## Tests

`./test.sh` compiles each program in `tests/` and `examples/` with `bfc` and gfortran and requires the
same output and exit status. Each file in `tests/bad/` must be refused by both compilers, with a
position from `bfc`, exit status 1 and no executable. Result: 100 of 100 (gfortran 13.3, Clang 18.1).

GCC's own test suite was used as an outside check. It is not included here because it is GPL.

**Programs that run.** "Same" means the same exit status as gfortran; most of these programs check
themselves and exit nonzero on a wrong answer.

| GCC tests | Files | Same, first run | Same, now | Refused | Different |
| --- | --- | --- | --- | --- | --- |
| `gfortran.fortran-torture/execute` | 223 | 111 (50%) | 172 (77%) | 50 | 1 |
| `gfortran.dg`, `dg-do run`, `.f90` | 1999 | 850 (43%) | 1029 (51%) | 930 | 40 |

Failures in these runs were used to fix the compiler, so the figures describe these files and do not
predict how unseen code will do. In 24 of the 40 differences gfortran itself fails, because the test
needs special options that were not passed. The other 16, and the one above, are extensions,
nonconforming programs, and gaps listed under "What does not".

**Files that only compile.** Valid files the compiler had not been tried on before; "accepted" means
Clang also accepts the output. The first run is the better guide to unseen code.

| GCC tests | Files | Accepted, first run | Accepted, now |
| --- | --- | --- | --- |
| `gfortran.fortran-torture/compile` | 80 | 65 (81%) | 66 (82%) |
| `gfortran.dg`, `dg-do compile`, no expected errors or options | 734 | 436 (59%) | 450 (61%) |

All the rest are refused, except one file whose 10-million-element `data` statement makes more than a
gigabyte of LLVM IR.

**Broken input.** 6000 random mutations of the test programs: 5517 refused with a position, 483 still
valid enough to compile, no crash or hang. An earlier 6000 found one crash, since fixed.

## License

[MIT](LICENSE)
