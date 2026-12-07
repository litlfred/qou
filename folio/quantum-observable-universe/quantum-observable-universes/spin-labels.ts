import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-labels",
  authorNotes: [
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
});
