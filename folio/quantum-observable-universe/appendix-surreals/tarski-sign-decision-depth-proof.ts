import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tarski-sign-decision-depth",
  of: "prop:tarski-sign-decision-depth",
  title: "Proof that finite-$ signs are decided at a finite birthday",
  uses: ["prop:tarski-sign-decision-depth", "def:birthday-grading", "def:sign-sequence-of-braid"],
});
