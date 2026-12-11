import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:odd-dirac-square-laplacian",
  title: "The square of the odd Dirac operator is the Laplacian",
  tags: ["dirac", "laplacian", "hodge", "pre-transcription", "ring-level"],
  cites: ["eckmann1944", "lim2020"],
  lean: {
    ref: "qou:QOU.PreTranscription.T2OddDirac.odd_dirac_square_laplacian",
    validation: "leanok",
  },
  uses: ["def:odd-dirac-operator"],
  proofs: ["prf:odd-dirac-square-laplacian"],
});
