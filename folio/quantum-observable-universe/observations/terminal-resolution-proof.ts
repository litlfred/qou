import { proof } from "../../schema/builders";

export default proof({
  label: "prf:terminal-resolution",
  of: "prop:terminal-resolution",
  title: "Proof of the pair Skein nucleon identities",
  uses: ["prop:terminal-resolution", "lem:pair-skein-mass-formula"],
  lean: { ref: "qou:QOU.MassTheory.PairSkeinNucleon.terminal_resolution" },
});
