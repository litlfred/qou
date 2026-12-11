import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cell-expansion-exhaustive",
  title: "Proof that the cell expansion is exhaustive and unique",
  uses: ["thm:cell-expansion-exhaustive", "def:cell-term"],
  tags: ["mobius-inversion", "inclusion-exclusion"],
});
