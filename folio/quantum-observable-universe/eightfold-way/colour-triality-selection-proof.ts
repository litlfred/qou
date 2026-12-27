import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-triality-selection",
  of: "prop:colour-triality-selection",
  title: "Proof of the triality selection rule",
  uses: ["prop:colour-triality-selection"],
  lean: { ref: "qou:QOU.Eightfold.TrialitySelectionRule.identification_invisible_to_selection_rule" },
});
