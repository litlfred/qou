import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gqou-multiindex-transfer-and-quantum-pressure-unification",
  of: "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
  uses: [
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "prop:discrete-quantum-pressure",
    "prop:transfer-matrix-identities",
    "prop:kron-reduction",
  ],
  tags: [
    "appendix",
    "standard-model",
    "operator-completeness",
    "transfer-matrix",
    "quantum-pressure",
  ],
});
