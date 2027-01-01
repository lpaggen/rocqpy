ocamlfind ocamlopt \
    -package compiler-libs.common \
    -linkpkg test.ml -o test

./test
