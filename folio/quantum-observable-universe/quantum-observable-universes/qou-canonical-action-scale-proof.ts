import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qou-canonical-action-scale",
  of: "prop:qou-canonical-action-scale",
  title: "Proof: compare the actions at the zero state and at one regular state",
  lean: { ref: "qou:QOU.CanonicalAction.proportional_iff", validation: "leanok" },
  uses: ["prop:qou-canonical-action"],
});
