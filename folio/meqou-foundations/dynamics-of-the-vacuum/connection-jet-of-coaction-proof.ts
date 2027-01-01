import { proof } from "../../schema/builders";

export default proof({
  of: "prop:connection-jet-of-coaction",
  label: "prf:connection-jet-of-coaction",
  lean: {
    ref: "qou:QOU.PreTranscription.T2CoactionDefect.connection_jet_of_coaction",
    validation: "leanok",
  },
  uses: ["prop:connection-jet-of-coaction", "lem:coaction-defect-composition"],
});
