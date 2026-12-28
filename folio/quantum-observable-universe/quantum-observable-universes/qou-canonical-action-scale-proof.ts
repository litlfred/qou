import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-canonical-action-scale",
  of: "prop:qou-canonical-action-scale",
  title: "Proof: compare the actions at the zero state and at one regular state",
  lean: { ref: "qou:QOU.CanonicalAction.action_scale_every_item", validation: "leanok" },
  uses: ["prop:qou-canonical-action"],
});
