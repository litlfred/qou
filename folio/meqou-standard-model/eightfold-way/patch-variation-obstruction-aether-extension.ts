import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:patch-variation-obstruction-aether-extension",
  title:
    "No constant rational target pins the cleared modular equation on three patches, while the quadratic aether extension splits at every patch $q > 1$",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.patch_variation_obstruction_and_aether_quadratic_extension",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:thm:klein-and-bring-elliptic-quotient-j-invariants", "meqou-foundations:def:aether-parameter"],
  proofs: ["prf:patch-variation-obstruction-aether-extension"],
  tags: ["eightfold-way", "ordered-ring", "aether", "modular-equation"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from the bundle thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes, one result per independent Lean lemma (RT-3 rank 3, owner card 2026-12-29; bean qou-da6d)." },
  ],
});
