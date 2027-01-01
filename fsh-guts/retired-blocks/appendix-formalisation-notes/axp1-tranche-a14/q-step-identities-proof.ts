import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-step-identities",
  of: "prop:q-step-identities",
  title: "Proof of the step identities",
  uses: ["prop:q-step-identities"],
  lean: { ref: "qou:QOU.Core.QStepIdentities.q_step_identities" },
});
