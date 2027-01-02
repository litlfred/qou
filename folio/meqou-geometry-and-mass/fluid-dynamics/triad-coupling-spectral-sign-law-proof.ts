import { proof } from "../../schema/builders";

export default proof({
  label: "prf:triad-coupling-spectral-sign-law",
  of: "prop:triad-coupling-spectral-sign-law",
  title: "Proof: The triad coupling of the q-Laplacian: an exact law and its signs",
  uses: ["prop:triad-coupling-spectral-sign-law", "prop:haar-energy-budget-q-laplacian"],
  lean: { ref: "qou:QOU.FluidDynamics.GammaSignLaw.triad_coupling_sign_law" },
});
