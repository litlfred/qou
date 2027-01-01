import { prose } from "../../schema/builders";

export default prose({
  label: "sec:vacuum-transfer-intro",
  uses: [
    "prop:transfer-matrix-difference-equation",
    "prop:transfer-element-identities",
    "def:hecke-transfer-matrix-operator",
    "prop:hecke-transfer-matrix-identities",
    "def:hecke-chebyshev-crossing-coefficients",
  ],
});
