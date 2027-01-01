import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-pochhammer-todd-expansion",
  of: "prop:q-pochhammer-todd-expansion",
  title: "Proof: The Todd expansion of the logarithm of the infinite q-Pochhammer product",
  uses: ["prop:q-pochhammer-todd-expansion", "meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants"],
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.hbarLogPoch_eq_todd_expansion" },
});
