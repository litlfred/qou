import { proof } from "../../schema/builders";

export default proof({
  of: "lem:coaction-defect-composition",
  label: "prf:coaction-defect-composition",
  lean: {
    ref: "qou:QOU.PreTranscription.T2CoactionDefect.coaction_defect_composition",
    validation: "leanok",
  },
  uses: ["lem:coaction-defect-composition"],
});
