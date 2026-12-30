import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cell-expansion-connected",
  title: "Proof that separable observables have connected cell terms",
  lean: { ref: "qou:QOU.Core.CellExpansion.connected_expansion_every_item" },
  uses: ["thm:cell-expansion-connected", "thm:cell-expansion-exhaustive", "def:cell-term"],
  tags: ["mobius-inversion", "product-of-power-sets"],
});
