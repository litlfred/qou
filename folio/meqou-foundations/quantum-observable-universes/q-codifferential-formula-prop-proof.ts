import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-codifferential-formula",
  title: "Proof of the closed formula for the q-codifferential",
  lean: { ref: "qou:QOU.QuantumGeometry.q_codifferential_every_item" },
  uses: [
    "prop:q-codifferential-formula",
    "def:categorical-q-ext-deriv",
    "ex:reeb-decomposition",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean declaration `QOU.QuantumGeometry.q_codifferential_formula` proves the formula for every module with a bilinear pairing and six linear operators satisfying the three adjointness relations above (the structure `ContactFormAlgebra`), with no axiom; uniqueness is `δq_unique` under an explicit non-degeneracy hypothesis. The three adjointness relations are inputs to that structure,»" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"This is the replacement rule of the [Reeb decomposition](#ex:reeb-decomposition) made precise.\" (forward link to a later chapter.)" },
  ],
});
