import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-bruhat-quatrisson-hp1",
  title: "Proof of Proposition 4.1",
  of: "prop:fl-bruhat-quatrisson-hp1",
  uses: ["prop:fl-bruhat-quatrisson-hp1", "sp2-commutator-table", "prop:fl-schouten-bracket", "lem:fl-kappa-multiplicative"],
  cites: ["fothleitner2003"],
});
