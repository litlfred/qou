import { proof } from "../../schema/builders";

export default proof({
  label: "prf:commutative-model",
  title: "Proof of Proposition 6.2.2",
  of: "prop:commutative-model",
  uses: ["prop:commutative-model", "thm:buchberger-criterion"],
  cites: ["leitner2005"],
});
