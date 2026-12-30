import { proof } from "../../schema/builders";

export default proof({
  of: "prop:varying-parameter-reading",
  label: "prf:varying-parameter-reading",
  lean: {
    ref: "qou:QOU.PreTranscription.T2VaryingParameterReading.varying_parameter_reading",
    validation: "leanok",
  },
  uses: ["prop:varying-parameter-reading"],
});
