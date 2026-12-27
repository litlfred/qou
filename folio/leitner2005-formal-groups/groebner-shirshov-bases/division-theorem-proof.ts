import { proof } from "../../schema/builders";

export default proof({
  label: "prf:division",
  title: "Proof of Theorem 3.1.2",
  of: "thm:division",
  uses: ["thm:division", "def:admissible-system"],
  cites: ["leitner2005"],
});
