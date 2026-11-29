import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:depth-2-identification-bloch-suslin",
  title:
    "Depth-2 identification of $G^{(2)}(\\mathcal{H}_q)$ with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$ — provable via Bloch--Suslin",
  lean: {
    ref: "qou:QOU.AppendixSurreals.Depth2IdentificationBlochSuslin.depth_2_identification",
    validation: "not_checked",
  },
  uses: ["prop:borel-partial-resolution"],
  cites: ["bloch2000", "suslin1991"],
  tags: [
    "bloch-suslin",
    "k_3-indecomposable",
    "depth-2-identification",
    "keystone-discharge",
    "graded-mikusinski",
    "theorem-level",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration depth_2_identification proves only that a map and an inverse supplied by the context structure Depth2IdentificationContext are mutually inverse, by projecting the structure's fields; the identification of the depth-2 quotient with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$ via the Bloch group and Suslin's isomorphism is not formalised." },
  ],
});
