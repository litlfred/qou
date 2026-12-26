import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bernoulli-numbers-integer-recursion",
  of: "prop:bernoulli-numbers-integer-recursion",
  title: "Proof: An integer recursion for the Bernoulli numbers",
  uses: ["prop:bernoulli-numbers-integer-recursion", "thm:divided-power-generating-functions"],
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.dyadicToddInt_eq_dyadicCayleyKummer_bernoulli'" },
});
