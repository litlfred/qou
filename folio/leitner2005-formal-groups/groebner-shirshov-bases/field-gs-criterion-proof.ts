import { proof } from "../../schema/builders";

export default proof({
  label: "prf:field-gs-criterion",
  title: "Proof of Proposition 3.1.6",
  of: "prop:field-gs-criterion",
  uses: ["prop:field-gs-criterion", "def:admissible-system", "thm:division"],
  cites: ["leitner2005"],
});
