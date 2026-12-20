import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-kappa-multiplicative",
  title: "Proof of Lemma 5.3 (this edition, erratum E5.1)",
  of: "lem:fl-kappa-multiplicative",
  uses: ["lem:fl-kappa-multiplicative", "fl-flag-lambda"],
  cites: ["fothleitner2003"],
});
