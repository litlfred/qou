import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:adiabatic-boundary-observational-uncertainty",
  title:
    "Adiabatic switching boundary cancellation, finite-tick window saturation, and the dynamical--Berry observational uncertainty split",
  uses: [
    "def:observation",
    "rem:two-observer-parallelogram",
    "rem:observation-intent-energy",
    "prop:sorting-color-energy",
  ],
  proofs: ["prf:adiabatic-boundary-observational-uncertainty"],
  lean: {
    ref: "qou:QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty.discrete_abel_kato_boundary_telescoping",
  },
  computation: {
    engine: "mpmath",
    script:
      "computations/probes/adiabatic_boundary_observational_uncertainty_probe.py",
    witness:
      "computations/probes/adiabatic-boundary-observational-uncertainty-probe.witness.json",
    status: "verified",
  },
  tags: [
    "observation",
    "adiabatic-theorem",
    "boundary-error",
    "berry-curvature",
    "uncertainty",
    "hecke-algebra",
    "aether-parameter",
  ],
});
