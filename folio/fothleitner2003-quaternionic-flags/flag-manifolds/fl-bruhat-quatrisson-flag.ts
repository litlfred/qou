import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-bruhat-quatrisson-flag",
  title: "Proposition 5.1 (The Bruhat quatrisson structure on $F_n$)",
  provedIn: { cite: "fothleitner2003", locator: "§5, Prop. 5.1" },
  proofs: ["prf:fl-bruhat-quatrisson-flag"],
  uses: ["fl-flag-lambda", "def:fl-quatrisson", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
