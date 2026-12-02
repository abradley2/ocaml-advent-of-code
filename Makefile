.PHONY: build
build: 
	dune build
	cp _build/default/bin/advent_of_code.exe advent_of_code.exe
	mv -f advent_of_code.exe advent_of_code

.PHONY: init
init: _opam/
	opam install --switch=. . dune ocaml-lsp-server ocamlformat
	eval "$(opam env --switch=. --set-switch)"

.PHONY: clean
clean:
	-rm -rf ./_opam
	-rm -rf ./_build
	-rm -f advent_of_code

.PHONY: format
format:
	ocamlformat --inplace ./**/*.ml

_opam/:
	opam switch create ./ 5.5.2

_build/: _opam/
	dune build
