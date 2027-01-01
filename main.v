From Stdlib Require Import Bool.
From Stdlib Require Import Extraction.
From Stdlib Require Import ExtrOcamlBasic.

Definition negate (b : bool) : bool :=
  negb b.

Theorem negate_involutive :
  forall b : bool, negate (negate b) = b.
Proof.
  intros b.
  destruct b; reflexivity.
Qed.

Extraction Language OCaml.

Extraction "verified.ml" negate.
