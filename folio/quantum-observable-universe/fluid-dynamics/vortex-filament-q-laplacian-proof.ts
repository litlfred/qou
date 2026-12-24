import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vortex-filament-q-laplacian",
  of: "prop:vortex-filament-q-laplacian",
  title: "Proof that the filament modes diagonalise the square of the $q$-Euler operator",
  uses: ["prop:vortex-filament-q-laplacian"],
  lean: { ref: "qou:QOU.FluidDynamics.VortexFilamentQLaplacian.vortex_filament_q_laplacian" },
});
