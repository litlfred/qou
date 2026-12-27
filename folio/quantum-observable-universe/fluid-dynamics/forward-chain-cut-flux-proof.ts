import { proof } from "../../schema/builders";

export default proof({
  label: "prf:forward-chain-cut-flux",
  of: "prop:forward-chain-cut-flux",
  title: "Proof: Energy flux across a cut in a chain of transfers",
  uses: ["prop:forward-chain-cut-flux"],
  lean: { ref: "qou:QOU.FluidDynamics.ChainCutFlux.flux_not_infinitesimal_window" },
});
