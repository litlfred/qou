import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-pochhammer-todd-series",
  renamedFrom: ["prf:q-pochhammer-todd-expansion"],
  title: "Proof of the formal Bernoulli--Todd expansion for the $q$-Pochhammer logarithm",
  of: "prop:q-pochhammer-todd-series",
  uses: ["prop:q-pochhammer-todd-series"],
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.todd_expansion_every_item" },
});
