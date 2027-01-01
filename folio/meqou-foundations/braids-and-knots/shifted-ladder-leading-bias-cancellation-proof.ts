import { proof } from "../../schema/builders";

export default proof({
  label: "prf:shifted-ladder-leading-bias-cancellation",
  title: "Proof of prop:shifted-ladder-leading-bias-cancellation",
  proves: "prop:shifted-ladder-leading-bias-cancellation",
  uses: ["prop:shifted-ladder-leading-bias-cancellation"],
  tags: ["ring-identity", "ladder-sequence", "bias-correction"],
});
