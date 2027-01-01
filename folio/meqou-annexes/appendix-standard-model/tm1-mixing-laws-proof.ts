import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tm1-mixing-laws",
  of: "prop:tm1-mixing-laws",
  title: "Proof: Mixing laws when the first tribimaximal column is kept",
  uses: ["prop:tm1-mixing-laws"],
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.tm1_projectors_complete_hermitian_idempotent_orthogonal" },
});
