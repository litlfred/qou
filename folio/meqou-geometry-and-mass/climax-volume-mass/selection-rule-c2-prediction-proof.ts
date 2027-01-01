import { proof } from "../../schema/builders";

export default proof({
  label: "prf:selection-rule-c2-prediction",
  title: "Proof of the selection rule at c = 2",
  uses: ["prop:selection-rule-c2-prediction", "prop:selection-rule-anchors-c1-c3"],
  lean: {
    ref: "qou:QOU.Mass.selection_rule_c2_prediction_derived",
    validation: "not_checked",
  },
});
