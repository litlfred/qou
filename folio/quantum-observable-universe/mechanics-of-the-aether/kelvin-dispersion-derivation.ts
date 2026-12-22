import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kelvin-dispersion-derivation",
  lean: { ref: "qou:QOU.FluidDynamics.qLaplacianPoly_X_pow", validation: "not_checked" },
  title: "Kelvin wave dispersion from the $q$-Laplacian eigenvalue problem",
  uses: ["def:q-navier-stokes", "prop:vortex-filament-q-laplacian"],
  tags: ["kelvin-wave", "dispersion", "q-laplacian", "eigenvalue", "derivation"],
});
