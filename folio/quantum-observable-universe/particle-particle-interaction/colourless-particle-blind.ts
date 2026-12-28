import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:colourless-particle-blind",
  title: "A colourless particle feels no whole meeting",
  lean: { ref: "qou:QOU.BondCommutator.colourless_blind" },
  uses: ["def:categorical-time", "def:categorical-interaction", "prop:categorical-interaction-calculus"],
  proofs: ["prf:colourless-particle-blind"],
  cites: ["joyal1993"],
  tags: ["key-result", "interaction", "ribbon", "colour-singlet"],
});
