import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-action-multiplicative",
  title: "Proposition 5.4 (The action on $F_n$ is multiplicative)",
  proofs: ["prf:fl-action-multiplicative"],
  uses: ["prop:fl-bruhat-quatrisson-flag", "def:fl-mult-act", "lem:fl-kappa-multiplicative"],
  cites: ["fothleitner2003"],
});
