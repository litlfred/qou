import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-pochhammer-todd-series",
  renamedFrom: ["prop:q-pochhammer-todd-expansion"],
  title: "Formal Bernoulli--Todd expansion of the $q$-Pochhammer logarithm over a $\\mathbb{Q}$-algebra",
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.hbarLogPoch_eq_todd_expansion", validation: "not_checked" },
  proofs: ["prf:q-pochhammer-todd-series"],
  uses: [],
  cites: ["zagier-dilogarithm"],
  tags: ["dilogarithm", "bernoulli-numbers", "todd-series", "formal-power-series"],
});
