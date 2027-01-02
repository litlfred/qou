import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rank3-companion-cayley-hamilton",
  title:
    "Characteristic polynomial and Cayley--Hamilton law of the rank-$3$ companion $q$-difference operator",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.companion3_char_poly_and_cayley_hamilton",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:thm:klein-and-bring-elliptic-quotient-j-invariants"],
  proofs: ["prf:rank3-companion-cayley-hamilton"],
  tags: ["eightfold-way", "q-difference", "companion-matrix"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from the bundle thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes, one result per independent Lean lemma (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
  ],
});
