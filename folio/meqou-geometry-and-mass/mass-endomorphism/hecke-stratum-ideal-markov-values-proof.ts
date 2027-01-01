import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-stratum-ideal-markov-values",
  title: "Proof of prop:hecke-stratum-ideal-markov-values",
  proves: "prop:hecke-stratum-ideal-markov-values",
  uses: ["prop:hecke-stratum-ideal-markov-values"],
  tags: ["markov-trace", "stratum-ideal", "hecke-algebra"],
});
