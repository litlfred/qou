import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ordered-field-tarski-sign-depth",
  renamedFrom: ["prf:tarski-sign-decision-depth"],
  proves: "prop:ordered-field-tarski-sign-depth",
});
