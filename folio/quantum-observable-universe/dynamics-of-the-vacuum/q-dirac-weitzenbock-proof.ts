import { proof } from "../../schema/builders";

export default proof({
  of: "prop:q-dirac-weitzenbock",
  label: "prf:q-dirac-weitzenbock",
  lean: {
    ref: "qou:QOU.PreTranscription.T2DqVaryingParameter.q_dirac_weitzenbock",
    validation: "leanok",
  },
  uses: ["prop:q-dirac-weitzenbock", "prop:dq-square-varying-parameter"],
});
