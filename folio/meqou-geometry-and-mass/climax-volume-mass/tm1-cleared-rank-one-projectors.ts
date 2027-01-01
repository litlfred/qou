import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tm1-cleared-rank-one-projectors",
  renamedFrom: ["prop:tm1-mixing-laws"],
  title: "Cleared rank-one projectors fixing the first tribimaximal column over $R[\\sigma, i]$",
  uses: [],
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.tm1_reactor_atmospheric_octant_and_jarlskog_laws" },
  tags: ["algebra", "unitary-matrix", "projectors", "commutative-ring"],
  proofs: ["prf:tm1-cleared-rank-one-projectors"],
});
