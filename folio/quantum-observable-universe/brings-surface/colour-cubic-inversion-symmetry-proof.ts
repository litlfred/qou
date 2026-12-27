import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-cubic-inversion-symmetry",
  of: "prop:colour-cubic-inversion-symmetry",
  title: "Proof: The colour cubic under inversion of the spacetime ratio",
  uses: ["prop:colour-cubic-inversion-symmetry"],
  lean: { ref: "qou:QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.cubicDisc_pullbackAffineScale_and_branch_locus_invariance" },
});
