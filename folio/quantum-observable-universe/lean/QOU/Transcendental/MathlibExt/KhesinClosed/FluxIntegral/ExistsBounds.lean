import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral.CdensEqZero

/-!
# The flux of the field through a small loop: `exists_bounds`

One step towards `integral_fluxDens`; see `FluxIntegral.lean`.

Archimedean step: T2 exists_bounds
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

/-- A closed curve has bounded coordinates and speed. -/
lemma exists_bounds {η : ℝ → R3} (hη : ClosedCurve 1 η) : ∃ ρ B : ℝ, 0 ≤ B ∧
    (∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) ∧
      ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B := by
  obtain ⟨ρ, hρ⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (continuous_nrm.comp_continuousOn hη.cont)
  obtain ⟨B, hB0, hB⟩ := hη.ae_deriv
  refine ⟨ρ, 3 * B, by positivity, fun t ht => (le_abs_self _).trans (hρ t ht), ?_⟩
  filter_upwards [hB] with t ht
  exact (nrm_le _).trans (mul_le_mul_of_nonneg_left ht (by norm_num))

end

end MathlibExt.KhesinClosed
