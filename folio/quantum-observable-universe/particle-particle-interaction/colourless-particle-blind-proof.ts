import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colourless-particle-blind",
  of: "prop:colourless-particle-blind",
  title: "A colourless particle feels no whole meeting",
  uses: ["prop:colourless-particle-blind", "prop:categorical-interaction-calculus"],
  lean: { ref: "qou:QOU.BondCommutator.colourless_blind" },
});
