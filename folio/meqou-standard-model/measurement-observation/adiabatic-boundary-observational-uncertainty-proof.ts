import { proof } from "../../schema/builders";

export default proof({
  label: "prf:adiabatic-boundary-observational-uncertainty",
  of: "thm:adiabatic-boundary-observational-uncertainty",
  title:
    "Proof of Adiabatic switching boundary cancellation, finite-tick window saturation, and the dynamical--Berry observational uncertainty split",
  uses: [
    "thm:adiabatic-boundary-observational-uncertainty",
    "meqou-foundations:def:observation",
  ],
  lean: {
    ref: "qou:QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty.adiabatic_boundary_observational_uncertainty",
  },
});
