import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qou-canonical-action-scale",
  title: "The canonical action and the scale of the Frobenius form",
  lean: { ref: "qou:QOU.CanonicalAction.proportional_iff", validation: "leanok" },
  uses: ["prop:qou-canonical-action", "sec:categorical-action-notation"],
  proofs: ["prf:qou-canonical-action-scale"],
  tags: ["action", "canonical", "uniqueness", "normalisation"],
});
