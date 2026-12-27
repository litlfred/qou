import { proof } from "../../schema/builders";

export default proof({
  label: "prf:separable-algebra-hochschild-homology-vanishing",
  title: "Proof: Hochschild homology of a separable algebra vanishes in positive degree",
  uses: ["prop:separable-algebra-hochschild-homology-vanishing", "def:hochschild-homology"],
});
