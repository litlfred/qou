import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:qou-canonical-action-unique",
  tracking: ["qou-gucy"],
  title: "Uniqueness of the canonical action up to a scalar",
  lean: {
    ref: "qou:QOU.qou_canonical_action_unique_up_to_scalar",
  },
  uses: [
    "prop:qou-canonical-action",
    "sec:categorical-action-notation",
  ],
  tags: ["action", "canonical", "uniqueness", "normalisation", "conditional"],
});
