import { proof } from "../../schema/builders";

export default proof({
  label: "prf:r-matrix-braiding-structure",
  of: "prop:r-matrix-braiding-structure",
  title: "Proof of the Yang–Baxter equation and the braid representation",
  uses: ["prop:r-matrix-braiding-structure", "prop:braid-action-tensor"],
  cites: ["drinfeld1985", "kassel1995", "jimbo1986"],
  lean: { ref: "qou:QOU.Mass.QuantumSl2.Alg.uq_rMatrix_braiding_structure" },
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The proof no longer uses Drinfeld's construction as a cited input: the R-matrix is defined in the completion over weight algebras, and its axioms are proved there. lean.ref pointed at a file without declarations; it now points at uq_rMatrix_braiding_structure." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (issue #17303). Former wording: The Lean formalisation takes $\\mathcal{R}$ to be the compatible family of these actions, an element of the completion of the tensor square over such modules, and proves the three axioms there; it does not use the $h$-adic algebra." },
  ],
});
