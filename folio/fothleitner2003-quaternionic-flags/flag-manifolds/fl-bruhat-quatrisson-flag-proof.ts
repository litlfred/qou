import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-bruhat-quatrisson-flag",
  title: "Proof of Proposition 5.1",
  of: "prop:fl-bruhat-quatrisson-flag",
  uses: ["prop:fl-bruhat-quatrisson-flag", "prop:fl-bruhat-quatrisson-hp1", "prop:fl-leaves-in-cells"],
  cites: ["fothleitner2003"],
});
