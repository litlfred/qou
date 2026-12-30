import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:adiabatic-boundary-observational-uncertainty",
  title:
    "Adiabatic switching boundary cancellation, finite-tick window saturation, and the dynamical--Berry observational uncertainty split",
  uses: [
    "meqou-foundations:def:observation",
    "meqou-foundations:rem:two-observer-parallelogram",
    "rem:observation-intent-energy",
    "meqou-foundations:prop:sorting-color-energy",
  ],
  proofs: ["prf:adiabatic-boundary-observational-uncertainty"],
  lean: {
    ref: "qou:QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty.adiabatic_boundary_observational_uncertainty",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.InformationTheory.AdiabaticBoundaryObservationalUncertainty.adiabatic_boundary_observational_uncertainty. Axioms propext, Classical.choice, Quot.sound at most. Issue #21176." },
    { kind: "status", date: "2026-12-23", body: "The vanishing criterion for the Berry commutator over any commutative ring, where it was over an integral domain. Owner 2026-12-23: 'If a proof is over a field, reprove COMMRING r'." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11). Statement unchanged. Item-by-item Lean in AdiabaticBoundaryObservationalUncertainty.lean: (1) discrete_abel_kato_boundary_telescoping, boundary_smoothing_cancels_defects; (2) window_vanishes_of_oversmoothed_boundaries, binomialWindow_pos_at_interior; (3) stokes_strict_decrease_below_optimal, stokes_plateau_at_optimal, stokes_strict_increase_above_optimal, stokes_optimal_floor_pos_and_minimal; (4) exp2_mul_inv_eq_four, observation_parallelogram_berry_commutator, berry_holonomy_nonvanishing_iff, h3_photon_berry_floor_pos, observational_uncertainty_decomposition. Gap closed here: the H_3(q) Frobenius norm was a definition (halfH3BerryNormSq) stated in closed form; new h3_rho_commutator and h3_berry_frobenius_norm_sq compute [rho(sigma_0), rho(sigma_1)] = [[0, beta], [-beta, 0]] from the matrices and the squared Frobenius norm of the h-scaled commutator as 2 halfH3BerryNormSq q, given beta^2 = q^2 + 1 + q^{-2}." },
  ],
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
