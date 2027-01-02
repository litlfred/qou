import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:rsz-three-slope-splitting",
  title:
    "Slope sum rule, scalar degeneracy and the symmetric $(-r, 0, +r)$ splitting of a palindromic rank-$3$ profile",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.rsz_newton_three_slope_sum_and_scalar_vs_companion_splitting",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:thm:klein-and-bring-elliptic-quotient-j-invariants"],
  cites: ["ramis-sauloy-zhang2013"],
  proofs: ["prf:rsz-three-slope-splitting"],
  tags: ["eightfold-way", "q-difference", "newton-polygon"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from the bundle thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes, one result per independent Lean lemma (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
  ],
});
