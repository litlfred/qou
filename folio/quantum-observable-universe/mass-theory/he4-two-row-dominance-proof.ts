import { proof } from "../../schema/builders";

export default proof({
  label: "prf:he4-two-row-dominance",
  title: "Proof that the two-row stratum carries the whole $^4\\mathrm{He}$ Markov trace",
  uses: [
    "prop:he4-two-row-dominance",
    "def:two-row-stratum",
    "prop:y-lambda-closed-form-wenzl-bridge",
    "prop:convention-d-kills-antisymmetriser",
  ],
  cites: ["wenzl1988"],
});
