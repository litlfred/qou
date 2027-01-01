import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bernoulli-numbers-integer-recursion",
  of: "prop:bernoulli-numbers-integer-recursion",
  title: "Proof: An integer recursion for the Bernoulli numbers",
  uses: ["prop:bernoulli-numbers-integer-recursion", "meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants"],
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.bernoulli_integer_recursion_every_item" },
});
