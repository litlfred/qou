import { proof } from "../../schema/builders";

export default proof({
  label: "prf:normalised-linear-equivalence",
  title: "Proof that a normalised linear equivalence is unique",
  uses: ["prop:normalised-linear-equivalence"],
});
