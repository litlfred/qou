import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-action-multiplicative",
  title: "Proposition 5.4 (The action on $F_n$ is multiplicative)",
  provedIn: { cite: "fothleitner2003", locator: "§5, Prop. 5.4" },
  proofs: ["prf:fl-action-multiplicative"],
  lean: { ref: "fothleitner2003:FothLeitner2003.prop_5_4", validation: "leanok" },
  uses: ["prop:fl-bruhat-quatrisson-flag", "def:fl-mult-act", "lem:fl-kappa-multiplicative"],
  cites: ["fothleitner2003"],
});
