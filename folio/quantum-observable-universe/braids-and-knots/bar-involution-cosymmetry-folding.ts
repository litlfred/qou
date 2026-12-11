import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:bar-involution-cosymmetry-folding",
  title:
    "Involutive Block-Folding, Eightfold Cubic Complexity Reduction, and Cosymmetry Kernel-Face Certificates",
  lean: {
    ref: "qou:QOU.PreTranscription.BarInvolutionCosymmetryFolding.bar_involution_cosymmetry_folding_package",
    validation: "leanok",
  },
  uses: ["def:bar-involution"],
  citations: ["karapetiants-samko2001", "yudovich1991"],
  tags: [
    "bar-invariance",
    "involutive-operators",
    "cosymmetry",
    "conic-duality",
    "complexity",
  ],
});
