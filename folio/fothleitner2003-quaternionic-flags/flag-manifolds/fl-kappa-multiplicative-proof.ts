import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-kappa-multiplicative",
  title: "Proof of Lemma 5.3 (this edition)",
  of: "lem:fl-kappa-multiplicative",
  uses: ["lem:fl-kappa-multiplicative", "fl-flag-lambda"],
  cites: ["fothleitner2003"],
});
