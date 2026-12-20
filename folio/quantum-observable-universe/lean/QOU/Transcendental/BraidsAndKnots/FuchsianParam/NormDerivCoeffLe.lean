import QOU.Transcendental.BraidsAndKnots.FuchsianParam.HasDerivAtHparParam

/-!
# `FuchsianParam`, step 15 of 18: `norm_deriv_coeff_le`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_deriv_coeff_le
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Param
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

/-- **Cauchy estimate** for the `s`-derivatives of the coefficients. -/
theorem norm_deriv_coeff_le (hMd : ∀ j, 0 < j → DifferentiableOn ℂ (M j) U) {D : ℝ}
    (hD : ∀ s ∈ U, ∀ k, ‖coeff E hE M k s‖ * r ^ k ≤ D) (hr : 0 < r) {s : ℂ} {ρ' : ℝ}
    (hρ' : 0 < ρ') (hball : Metric.closedBall s ρ' ⊆ U) (k : ℕ) :
    ‖deriv (coeff E hE M k) s‖ ≤ D / r ^ k / ρ' := by
  refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hρ' ?_ fun z hz => ?_
  · apply DifferentiableOn.diffContOnCl
    rw [closure_ball s hρ'.ne']
    exact (differentiableOn_coeff E hE M hMd k).mono hball
  · rw [le_div_iff₀ (pow_pos hr k)]
    exact hD z (hball (Metric.sphere_subset_closedBall hz)) k

end Param
end QOU.KZ.FuchsianParam
