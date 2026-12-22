import { proof } from "../../schema/builders";

export default proof({
  label: "prf:discrete-vortex-spectrum",
  of: "prop:discrete-vortex-spectrum",
  title: "Proof that the $q$-rotor takes the values $[j]_q[j+1]_q$",
  uses: ["prop:discrete-vortex-spectrum"],
  lean: { ref: "qou:QOU.FluidDynamics.VortexRotorSpectrum.discrete_vortex_spectrum" },
});
