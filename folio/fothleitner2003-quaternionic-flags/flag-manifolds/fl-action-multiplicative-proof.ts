import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-action-multiplicative",
  title: "Proof of Proposition 5.4",
  of: "prop:fl-action-multiplicative",
  uses: ["prop:fl-action-multiplicative", "prop:fl-bruhat-quatrisson-flag", "lem:fl-kappa-multiplicative", "def:fl-mult-act"],
  cites: ["fothleitner2003"],
});
