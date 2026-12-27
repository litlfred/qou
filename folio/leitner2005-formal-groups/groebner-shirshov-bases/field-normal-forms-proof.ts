import { proof } from "../../schema/builders";

export default proof({
  label: "prf:field-normal-forms",
  title: "Proof of Proposition 3.1.5",
  of: "prop:field-normal-forms",
  uses: ["prop:field-normal-forms", "def:admissible-system"],
  cites: ["leitner2005"],
});
