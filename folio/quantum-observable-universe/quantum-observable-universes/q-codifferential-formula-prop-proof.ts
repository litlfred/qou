import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-codifferential-formula",
  title: "Proof of the closed formula for the q-codifferential",
  uses: [
    "prop:q-codifferential-formula",
    "def:categorical-q-ext-deriv",
    "ex:reeb-decomposition",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean declaration `QOU.QuantumGeometry.q_codifferential_formula` proves the formula for every module with a bilinear pairing and six linear operators satisfying the three adjointness relations above (the structure `ContactFormAlgebra`), with no axiom; uniqueness is `δq_unique` under an explicit non-degeneracy hypothesis. The three adjointness relations are inputs to that structure,»" },
  ],
});
