import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bar-involution-cosymmetry-folding",
  of: "thm:bar-involution-cosymmetry-folding",
  title:
    "Proof of Involutive Block-Folding, Eightfold Cubic Complexity Reduction, and Cosymmetry Kernel-Face Certificates",
  uses: ["thm:bar-involution-cosymmetry-folding"],
  lean: {
    ref: "qou:QOU.PreTranscription.BarInvolutionCosymmetryFolding.bar_involution_cosymmetry_folding_package",
  },
});
