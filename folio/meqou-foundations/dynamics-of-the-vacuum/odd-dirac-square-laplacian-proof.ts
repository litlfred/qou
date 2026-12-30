import { proof } from "../../schema/builders";

export default proof({
  of: "thm:odd-dirac-square-laplacian",
  label: "prf:odd-dirac-square-laplacian",
  lean: {
    ref: "qou:QOU.PreTranscription.T2OddDirac.odd_dirac_square_laplacian",
    validation: "leanok",
  },
  uses: ["thm:odd-dirac-square-laplacian", "def:odd-dirac-operator"],
});
