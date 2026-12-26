import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mass-ansatz-content-dichotomy",
  of: "prop:mass-ansatz-content-dichotomy",
  title: "Proof of the ansatz-content dichotomy",
  uses: ["prop:mass-ansatz-content-dichotomy"],
  lean: { ref: "qou:QOU.Eightfold.AnsatzContent.decuplet_has_content_nonet_does_not" },
});
