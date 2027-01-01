import { proof } from "../../schema/builders";

export default proof({
  of: "prop:dq-square-varying-parameter",
  label: "prf:dq-square-varying-parameter",
  lean: {
    ref: "qou:QOU.PreTranscription.T2DqVaryingParameter.dq_square_varying_parameter",
    validation: "leanok",
  },
  uses: ["prop:dq-square-varying-parameter"],
});
