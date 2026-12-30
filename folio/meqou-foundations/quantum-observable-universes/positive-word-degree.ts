import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:positive-word-degree",
  title: "On positive three-strand words the degree of the Markov trace is the crossing count",
  lean: {
    ref: "qou:QOU.LeastAction.PositiveWordDegree.positive_word_every_item",
    validation: "not_checked",
  },
  uses: ["lem:degree-max-plus-homomorphism", "def:dequantised-action"],
  proofs: ["prf:positive-word-degree"],
  tags: ["least-action", "tropical", "dequantisation", "hecke-algebra", "markov-trace", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.LeastAction.PositiveWordDegree.positive_word_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21252." },
  ],
});
