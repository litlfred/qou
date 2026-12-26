import { proof } from "../../schema/builders";

export default proof({
  label: "prf:complexified-octonion-ladder-operators",
  of: "prop:complexified-octonion-ladder-operators",
  title: "Proof: Ladder operators and colour singlets in the complexified octonions",
  uses: ["prop:complexified-octonion-ladder-operators"],
  lean: { ref: "qou:QOU.EightfoldWay.QDiffBranchInvarianceChiralFermionWordsAndFureyIdeals.gaussOctonion_vacuum_projectors_and_fock_ladder" },
});
