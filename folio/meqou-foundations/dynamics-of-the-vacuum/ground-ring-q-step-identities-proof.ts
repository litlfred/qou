import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ground-ring-q-step-identities",
  renamedFrom: ["prf:q-step-identities"],
  proves: "prop:ground-ring-q-step-identities",
});
