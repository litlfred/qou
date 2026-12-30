import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bar-involution-cosymmetry-folding",
  title:
    "Involutive Block-Folding, Eightfold Cubic Complexity Reduction, and Cosymmetry Kernel-Face Certificates",
  lean: {
    ref: "qou:QOU.PreTranscription.BarInvolutionCosymmetryFolding.bar_involution_every_item",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  cites: ["karapetiants-samko2001", "yudovich1991"],
  tags: [
    "bar-invariance",
    "involutive-operators",
    "cosymmetry",
    "conic-duality",
    "complexity",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.PreTranscription.BarInvolutionCosymmetryFolding.bar_involution_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21256." },
  ],
});
