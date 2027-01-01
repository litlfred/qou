import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ground-ring-q-step-identities",
  title: "Step identities in a commutative ring and the bar image of the bare step ratio",
  lean: {
    ref: "qou:QOU.Core.QStepIdentities.q_step_identities",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:ground-ring-q-step-identities"],
  tags: ["ground-ring", "q-steps", "bar-involution", "denominator-free"],
});
