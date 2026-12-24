import { proof } from "../../schema/builders";

export default proof({
  label: "prf:buchberger-criterion",
  title: "Proof of Theorem 3.1.3",
  of: "thm:buchberger-criterion",
  uses: ["thm:buchberger-criterion", "def:admissible-system", "thm:division"],
  cites: ["leitner2005"],
});
