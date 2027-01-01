ocamlfind ocamlopt \
    -package compiler-libs.common \
    -linkpkg ir.ml cmi_parser.ml -o cmi_parser

./cmi_parser