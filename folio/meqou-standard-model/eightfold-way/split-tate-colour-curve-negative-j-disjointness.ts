import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:split-tate-colour-curve-negative-j-disjointness",
  title:
    "Real split-nome Tate curves and the colour spectral curve are disjoint from every negative rational $j$-invariant",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.split_tate_and_colour_curve_disjoint_from_negative_rational_j",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:thm:klein-and-bring-elliptic-quotient-j-invariants", "prop:color-su3-from-g2"],
  cites: ["tate1974"],
  proofs: ["prf:split-tate-colour-curve-negative-j-disjointness"],
  tags: ["eightfold-way", "elliptic-curves", "ordered-ring", "j-invariant"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from the bundle thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes, one result per independent Lean lemma (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
  ],
});
