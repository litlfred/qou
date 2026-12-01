import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-labels",
  authorNotes: [
    { kind: "note", date: "2026-12-01", body: "Owner card answer 2026-12-01 \"Link it (Rec.)\" (relayed by the M_tower lead): the fibre dimensions cite prop:transcription-fibre-rank-two plus the dagger hypothesis of lem:su2-emergence-dagger-unitarity. No status or value change. The link points forward (the proposition sits after q is introduced, in sec:aether-parameter); one forward-link voice count accepted with the ruling." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration SpinDecomposition is a structure recording a spin labelling of simple objects as data, and the file proves the dimensions $1, 2, 3$ of $V_0, V_{1/2}, V_1$; the classification of the simple objects of $\\mathbf{C} \\simeq \\mathrm{Rep}(\\mathrm{SU}_q(2))$ by spin is not formalised." },
  ],
  title: "Spin labels and the fundamental object",
  lean: { ref: "qou:QOU.SpinDecomposition",
    validation: "axioms_only",
  },
  uses: ["thm:su2-emergence", "lem:su2-emergence-dagger-unitarity", "prop:transcription-fibre-rank-two"],
  proofs: ["prf:spin-labels"],
  examples: ["ex:spin-labels-su2"],
  tags: ["spin", "gauge-group"],
});
