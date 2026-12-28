import { proof } from "../../schema/builders";

export default proof({
  label: "prf:positive-word-degree",
  title: "Proof that the trace degree of a positive word is its length",
  lean: { ref: "qou:QOU.LeastAction.PositiveWordDegree.positive_word_every_item" },
  uses: ["prop:positive-word-degree", "lem:degree-max-plus-homomorphism"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: The Lean proof writes these multiplication rules, and the scaled trace values below, out as explicit tables over the six basis elements." },
  ],
});
