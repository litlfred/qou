import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-word-degree",
  title: "On positive three-strand words the degree of the Markov trace is the crossing count",
  lean: {
    ref: "qou:QOU.LeastAction.PositiveWordDegree.trace_degree",
    validation: "not_checked",
  },
  uses: ["lem:degree-max-plus-homomorphism", "def:dequantised-action", "conj:least-action-principle"],
  proofs: ["prf:positive-word-degree"],
  tags: ["least-action", "tropical", "dequantisation", "hecke-algebra", "markov-trace", "provable"],
});
