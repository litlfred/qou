import { prose } from "../../schema/builders";

export default prose({
  label: "sec:vacuum-quantum-plane-intro",
  uses: [
    "def:quantum-plane-covariant-action",
    "prop:quantum-plane-module-algebra",
    "def:covariant-q-laplacian",
    "prop:covariant-q-laplacian-central",
    "prop:q-laplacian-diagonal-by-degree",
    "prop:transfer-commutes-q-laplacian",
  ],
});
