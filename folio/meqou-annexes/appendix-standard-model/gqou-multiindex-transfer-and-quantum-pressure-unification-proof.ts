import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gqou-multiindex-transfer-and-quantum-pressure-unification",
  of: "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
  uses: [
    "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
    "meqou-foundations:prop:hecke-transfer-matrix-identities",
    "meqou-foundations:prop:kron-reduction",
  ],
  tags: [
    "appendix",
    "standard-model",
    "operator-completeness",
    "transfer-matrix",
    "quantum-pressure",
  ],
});
