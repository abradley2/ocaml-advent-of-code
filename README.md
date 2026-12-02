# Advent of Code

This project uses OCaml 5.5.2.

Initialize the project with `make init`. This creates a local opam switch and installs the project, its dependencies, `dune`, `ocaml-lsp-server`, and `ocamlformat`.

Then activate the switch in your current shell:

```sh
eval "$(opam env --switch=. --set-switch)"
```

Solutions for days 1 through 12 live in `solution/day_01.ml` through `solution/day_12.ml`.
Each module has placeholders for both parts and inline tests.

Save your puzzle input in `inputs/day_01.txt` (or the corresponding day's file). Input files are ignored by Git.

To run a solution, choose a day from 1 through 12 and a part from 1 through 2:

```bash
dune exec advent_of_code -- --day=1 --part=1 --input=inputs/day_01.txt

```

You may also use `dune build` to produce a binary and the run it directly
```bash
dune build
```
```bash
./_build/default/bin/advent_of_code.exe --day=1 --part=1 --input=inputs/day_01.txt 
```

To run all inline tests:

```bash
dune runtest
```
