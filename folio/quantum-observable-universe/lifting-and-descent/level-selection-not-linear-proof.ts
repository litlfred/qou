import { proof } from "../../schema/builders";

export default proof({
  label: "prf:level-selection-not-linear",
  title: "Proof that linear level-selection is excluded",
  uses: ["prop:level-selection-not-linear", "prop:tower-geometric-lower-bound"],
});
