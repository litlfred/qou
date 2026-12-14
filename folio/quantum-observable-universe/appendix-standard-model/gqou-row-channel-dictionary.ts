import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gqou-row-channel-dictionary",
  title: "Reading the operator rows through the two-port transfer channels",
  interprets: "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
  uses: [
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "prop:two-port-transfer-channel-calculus",
    "prop:tetrahedral-drift-sweedler-mean-and-euler-operator",
    "prop:q-tetrahedron-algebra-leonard-hinge-bridge",
    "prop:kron-reduction",
  ],
  tags: ["appendix", "standard-model", "transfer-matrix", "interpretation"],
});
