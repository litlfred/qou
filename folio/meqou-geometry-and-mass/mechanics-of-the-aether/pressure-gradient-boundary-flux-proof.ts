import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pressure-gradient-boundary-flux",
  of: "prop:pressure-gradient-boundary-flux",
  title: "Proof: The flux of a pressure gradient out of a region",
  uses: ["prop:pressure-gradient-boundary-flux"],
  lean: { ref: "qou:QOU.FluidDynamics.CausalConeBoundaryFlux.boundary_flux_every_item" },
});
