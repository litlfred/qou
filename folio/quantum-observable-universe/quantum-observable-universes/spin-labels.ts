import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-labels",
  provedIn: { cite: "kassel1995", locator: "Ch. VI (simple U_q(sl(2))-modules, q not a root of unity); Ch. V for q = 1" },
  authorNotes: [
    { kind: "note", date: "2026-12-08", body: "provedIn (result-completeness case c) names the source of the classification only: the simple finite-dimensional type-1 U_q(sl(2))-modules for q not a root of unity are the V_j of dimension 2j + 1 (Kassel, Ch. VI; Ch. V for U(sl(2)) at q = 1). Locator checked against the Springer chapter abstracts (Ch. VI: \"we classify the simple finite-dimensional modules of U_q\"); no finer theorem number could be confirmed. The equivalence C ≃ Rep(SU_q(2)) is a hypothesis of the statement (thm:su2-emergence gives only G ⊆ SU(2)), and the identifications V = V_{1/2}, Ad(A) ≅ V_1 are derived in prf:spin-labels from the classification and the Clebsch--Gordan rule, with the dimension bookkeeping checked by the Lean spin_labels." },
    { kind: "note", date: "2026-12-01", body: "Owner card answer 2026-12-01 \"authorNote only (Rec.)\" (relayed by the M_tower lead): the fibre dimensions dim τ(V_j) = 2j + 1 rest on prop:transcription-fibre-rank-two (rank two from unitarity + Bichon–De Rijdt–Vaes) under the dagger hypothesis of lem:su2-emergence-dagger-unitarity. Recorded here only, because that proposition sits after q is introduced (sec:aether-parameter), and a prose link would point forward. No status or value change." },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-07: the ref now points at the theorem spin_labels; the classification stays cited.) The Lean declaration SpinDecomposition is a structure recording a spin labelling of simple objects as data, and the file proves the dimensions $1, 2, 3$ of $V_0, V_{1/2}, V_1$; the classification of the simple objects of $\\mathbf{C} \\simeq \\mathrm{Rep}(\\mathrm{SU}_q(2))$ by spin is not formalised." },
  ],
  title: "Spin labels and the fundamental object",
  lean: { ref: "qou:QOU.SpinLabels.spin_labels",
    validation: "axioms_only",
  },
  uses: ["thm:su2-emergence"],
  proofs: ["prf:spin-labels"],
  examples: ["ex:spin-labels-su2"],
  tags: ["spin", "gauge-group"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/spin-labels-0.svg", blockIndex: 0, hash: "f9419c99c793" },
  ],

});
