import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fl-bruhat-quatrisson-hp1",
  title: "Proposition 4.1 (The Bruhat quatrisson structure on $\\mathbb{HP}^1$)",
  provedIn: { cite: "fothleitner2003", locator: "§4, Prop. 4.1" },
  proofs: ["prf:fl-bruhat-quatrisson-hp1"],
  lean: { ref: "fothleitner2003:FothLeitner2003.BruhatQuatrisson.prop_4_1", validation: "leanok" },
  uses: ["fl-hp1-kappa", "def:fl-quatrisson", "fl-spheroid-and-flag"],
  cites: ["fothleitner2003"],
});
