import { proof } from "../../schema/builders";

export default proof({
  label: "prf:r-matrix-braiding-structure",
  of: "prop:r-matrix-braiding-structure",
  title: "Proof of the Yang–Baxter equation and the braid representation",
  uses: ["prop:r-matrix-braiding-structure", "prop:braid-action-tensor"],
  cites: ["drinfeld1985", "kassel1995", "jimbo1986"],
  lean: { ref: "qou:BraidKnotOctonion.r_matrix_braiding_structure" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: The Lean formalisation takes $\\mathcal{R}$ to be the compatible family of these actions, an element of the completion of the tensor square over such modules, and proves the three axioms there; it does not use the $h$-adic algebra." },
  ],
});
