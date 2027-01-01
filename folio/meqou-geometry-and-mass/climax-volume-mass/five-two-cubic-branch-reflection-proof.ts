import { proof } from "../../schema/builders";

export default proof({
  label: "prf:five-two-cubic-branch-reflection",
  of: "prop:five-two-cubic-branch-reflection",
  title: "Proof of the branch data and reflection sum for the $5_2$ cubic",
  uses: ["prop:five-two-cubic-branch-reflection", "lem:rogers-dilogarithm-reflection"],
  lean: { ref: "qou:QOU.QBeta.FiveTwoComplexPentagon.branch_data_and_reflection_sum" },
});
