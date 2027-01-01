import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bloch-suslin-depth-two-models",
  renamedFrom: ["prop:depth-2-identification-bloch-suslin", "conj:depth-2-identification-bloch-suslin"],
  title: "Bloch--Suslin identification of primitive weight-two dilogarithm models with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$",
  lean: { ref: "qou:QOU.Transcendental.MassTheory.depth_two_identification_bloch_suslin", validation: "not_checked" },
  proofs: ["prf:bloch-suslin-depth-two-models"],
  uses: ["thm:number-order-borel-rank"],
  cites: ["bloch2000", "suslin1991"],
  tags: ["bloch-suslin", "k_3-indecomposable", "depth-2-identification", "bloch-group"],
});
