import { definition } from "../../schema/builders";

export default definition({
  label: "def:hecke-transfer-matrix-operator",
  defines: ["hecke-transfer-matrix-operator"],
  title: "Ring-first $2 \\times 2$ Hecke transfer matrix operator",
  lean: {
    ref: "qou:QOU.Archimedean.transferMatrixOf",
    validation: "leanok",
  },
  uses: ["prop:hecke-relations-from-braiding", "prop:transfer-matrix-difference-equation"],
  tags: [
    "transfer-matrix",
    "hecke-algebra",
    "regular-representation",
    "ring-first",
    "crossing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Ring-first `[CommRing R]` regular-representation matrix `QOU.Archimedean.transferMatrixOf h c d = !![c * h + d, c; c, d]` (`QOU/MassTheory/TransferMatrix.lean`) of any transfer element `c σ + d` on the ordered basis `(σ, 1)`.",
    },
  ],
});
