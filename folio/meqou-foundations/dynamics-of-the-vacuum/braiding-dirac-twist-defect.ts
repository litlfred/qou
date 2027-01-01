import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:braiding-dirac-twist-defect",
  title: "The braiding Dirac operator squares to the twist defect",
  tags: ["dirac", "braiding", "twist", "monodromy", "pre-transcription", "ring-level"],
  cites: ["joyal1993", "kassel1995"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2OddDirac.braiding_dirac_twist_defect",
    validation: "leanok",
  },
  uses: [
    "def:odd-dirac-operator",
    "thm:odd-dirac-square-laplacian",
    "def:quantum-universe",
    "def:rigid-monoidal-category",
  ],
  proofs: ["prf:braiding-dirac-twist-defect"],
});
