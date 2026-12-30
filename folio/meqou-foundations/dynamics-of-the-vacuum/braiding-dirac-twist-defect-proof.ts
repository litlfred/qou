import { proof } from "../../schema/builders";

export default proof({
  of: "prop:braiding-dirac-twist-defect",
  label: "prf:braiding-dirac-twist-defect",
  lean: {
    ref: "qou:QOU.PreTranscription.T2OddDirac.braiding_dirac_twist_defect",
    validation: "leanok",
  },
  uses: ["prop:braiding-dirac-twist-defect", "thm:odd-dirac-square-laplacian"],
});
