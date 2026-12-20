import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cyclotomic-dimension-synthesis-all-depths-sketch",
  renamedFrom: ["rem:cyclotomic-dimension-synthesis-all-depths-sketch"],
  sketch: true,
  of: "conj:cyclotomic-dimension-synthesis-all-depths",
  title: "Upper-bound sketch for cyclotomic dimension synthesis all depths",
  uses: ["conj:cyclotomic-dimension-synthesis-all-depths"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Depth-2 identification of $G^{(2)}(\\mathcal{H}_q)$ with $K_3^{\\mathrm{ind}}(F) \\otimes \\mathbb{Q}$](#conj:depth-2-identification-bloch-suslin))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([Borel's theorem partially discharges the depth correspondence's sharpness target — explicit dimensions](#prop:borel-partial-resolution))" },
  ],
});
