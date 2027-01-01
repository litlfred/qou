import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-pochhammer-todd-series",
  title: "Formal Bernoulli--Todd expansion of the $q$-Pochhammer logarithm over a $\\mathbb{Q}$-algebra",
  lean: { ref: "qou:QOU.QBeta.ToddDilogExpansion.hbarLogPoch_eq_todd_expansion" },
  uses: [],
  cites: ["zagier-dilogarithm"],
  tags: ["dilogarithm", "bernoulli-numbers", "todd-series", "formal-power-series"],
});
