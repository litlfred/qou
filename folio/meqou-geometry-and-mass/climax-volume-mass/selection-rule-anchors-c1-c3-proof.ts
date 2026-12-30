import { proof } from "../../schema/builders";

export default proof({
  label: "prf:selection-rule-anchors-c1-c3",
  title: "Proof of the selection-rule anchors at c = 1 and c = 3",
  uses: ["prop:selection-rule-anchors-c1-c3"],
  lean: {
    ref: "qou:QOU.Mass.SelectionRule.selection_rule_every_item",
    validation: "not_checked",
  },
});
