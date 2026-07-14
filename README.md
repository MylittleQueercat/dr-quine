# Dr_Quine

Dr_Quine demonstrates Kleene's recursion theorem through three self-reproducing or self-generating programs, implemented in both C and x86-64 assembly.

## Structure

- `C/` contains `Colleen.c`, `Grace.c`, `Sully.c`, and its `Makefile`.
- `ASM/` contains `Colleen.s`, `Grace.s`, `Sully.s`, and its `Makefile` for NASM ELF64 on x86-64 Linux.

## Programs

- **Colleen** is a classic quine that prints output identical to its own source code.
- **Grace** writes source code identical to itself into `Grace_kid.c` or `Grace_kid.s`.
- **Sully** starts with the integer `5`, recursively generates, compiles, and runs a child whose integer is decremented by one, and stops below zero. It produces six generations, from `5` to `0`.

## Build and Run

Build the C programs:

```sh
cd C
make
./Colleen
./Grace
./Sully
```

Build the x86-64 Linux assembly programs:

```sh
cd ASM
make
./Colleen
./Grace
./Sully
```

Both Makefiles provide the standard `all`, `clean`, `fclean`, and `re` rules.

## Verification

From the `C/` directory:

```sh
./Colleen > tmp_Colleen && diff tmp_Colleen Colleen.c
rm -f Grace_kid.c && ./Grace && diff Grace_kid.c Grace.c
rm -f Sully_[0-9] Sully_[0-9].c && ./Sully
diff Sully_5.c Sully_4.c
```

From the `ASM/` directory:

```sh
./Colleen > tmp_Colleen && diff tmp_Colleen Colleen.s
rm -f Grace_kid.s && ./Grace && diff Grace_kid.s Grace.s
rm -f Sully_[0-9] Sully_[0-9].s Sully_[0-9].o && ./Sully
diff Sully_5.s Sully_4.s
```

The programs do not use `argc` or `argv`, and they never read their own source files.
