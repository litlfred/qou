import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-labels",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration SpinDecomposition is a structure recording a spin labelling of simple objects as data, and the file proves the dimensions $1, 2, 3$ of $V_0, V_{1/2}, V_1$; the classification of the simple objects of $\\mathbf{C} \\simeq \\mathrm{Rep}(\\mathrm{SU}_q(2))$ by spin is not formalised." },
  ],
  title: "Spin labels and the fundamental object",
  lean: { ref: "qou:QOU.SpinDecomposition",
    validation: "axioms_only",
  },
  uses: ["thm:su2-emergence"],
  proofs: ["prf:spin-labels"],
  examples: ["ex:spin-labels-su2"],
  tags: ["spin", "gauge-group"],
});
