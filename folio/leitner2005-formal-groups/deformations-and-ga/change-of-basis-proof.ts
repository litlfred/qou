import { proof } from "../../schema/builders";

export default proof({
  label: "prf:change-of-basis",
  title: "Proof of Proposition 5.1.3",
  of: "prop:change-of-basis",
  uses: ["prop:change-of-basis", "def:multiplicative-basis", "def:additive-basis"],
  cites: ["leitner2005", "dieudonne1973"],
});
