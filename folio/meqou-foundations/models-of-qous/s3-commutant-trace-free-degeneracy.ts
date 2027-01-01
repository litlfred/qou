import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:s3-commutant-trace-free-degeneracy",
  renamedFrom: ["prop:s3-symmetric-generation-operators"],
  title: "The $S_3$ commutant on $R^3$ and degeneracy on the trace-free plane",
  lean: { ref: "qou:QOU.EightfoldWay.BringThreeGenAndPmnsOverlapBridge.s3_invariant_overlap_doublet_degeneracy_no_go" },
  uses: [],
  tags: ["algebra", "symmetric-group", "commutant", "commutative-ring"],
  proofs: ["prf:s3-commutant-trace-free-degeneracy"],
});
