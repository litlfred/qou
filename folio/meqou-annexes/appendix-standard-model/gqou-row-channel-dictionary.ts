import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gqou-row-channel-dictionary",
  title: "Reading the operator rows through the two-port transfer channels",
  interprets: "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
  uses: [
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "prop:two-port-transfer-channel-calculus",
    "meqou-foundations:prop:tetrahedral-drift-sweedler-euler",
    "meqou-foundations:rem:braided-monodromy-pressure",
    "meqou-geometry-and-mass:prop:q-tetrahedron-algebra-leonard-hinge-bridge",
    "meqou-foundations:prop:kron-reduction",
  ],
  tags: ["appendix", "standard-model", "transfer-matrix", "interpretation"],
  computation: {
    engine: "python+mpmath",
    script:
      "computations/standard_model/ntable_n50_n20_n64_probe.py",
    witness:
      "computations/standard_model/ntable-n50-n20-n64.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
