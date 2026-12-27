import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colour-cubic-inversion-symmetry",
  title: "The colour cubic under inversion of the spacetime ratio",
  lean: { ref: "qou:QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.colorCubic_cleared_palindromic_lift_and_reciprocal_quotient" },
  proofs: ["prf:colour-cubic-inversion-symmetry"],
  uses: ["prop:color-elliptic"],
  tags: ["brings-surface", "elliptic-curves", "discriminant", "symmetry"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 10). Section 1 of QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals (qou-d8de). Item 1 is cubicDisc_pullbackAffineScale_and_branch_locus_invariance; items 2 to 4 are the lean.ref. The Lean theorem for item 1 takes mu and alpha to be units; the general case is the polynomial argument in the proof block. The fixed-point count is an argument in the block: the Lean theorem has the values D(1), D(-1), F_{-1}(0) and the arithmetic. Sorry-free; CommRing." },
  ],
});
