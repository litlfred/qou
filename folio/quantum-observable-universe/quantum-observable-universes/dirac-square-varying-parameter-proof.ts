import { proof } from "../../schema/builders";

export default proof({
  of: "prop:dirac-square-varying-parameter",
  label: "prf:dirac-square-varying-parameter",
  lean: {
    ref: "qou:QOU.PreTranscription.T2DiracVaryingParameter.dirac_square_varying_parameter",
    validation: "leanok",
  },
  uses: ["prop:dirac-square-varying-parameter"],
});
