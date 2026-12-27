import QOU.Transcendental.MathlibExt.QDiffSummation.LaurentCoeff

/-!
# Cauchy's bound for Laurent coefficients

Archimedean step: T1 exists_norm_laurentCoeff_le
-/

set_option autoImplicit false

namespace MathlibExt.QDiffSummation

open Complex Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

/-- On each circle of radius `r` the coefficients satisfy `‖aₙ‖ rⁿ ≤ C`. -/
theorem exists_norm_laurentCoeff_le {f : ℂ → E} (hf : DifferentiableOn ℂ f {0}ᶜ) {r : ℝ}
    (hr : 0 < r) : ∃ C, ∀ n : ℤ, ‖laurentCoeff f n‖ * r ^ n ≤ C := by
  have hc : ContinuousOn f (sphere (0 : ℂ) r) := hf.continuousOn.mono fun z hz h0 => by
    rw [Set.mem_singleton_iff.1 h0, mem_sphere, dist_self] at hz
    exact hr.ne hz
  obtain ⟨C, hC⟩ := (isCompact_sphere (0 : ℂ) r).exists_bound_of_continuousOn hc
  refine ⟨C, fun n => ?_⟩
  rw [laurentCoeff_eq hf n hr]
  have h := circleIntegral.norm_two_pi_i_inv_smul_integral_le_of_norm_le_const
    (f := fun z => z ^ (-n - 1) • f z) (c := 0) (R := r) (C := r ^ (-n - 1) * C) hr.le
    fun z hz => by
      rw [norm_smul, norm_zpow, mem_sphere_zero_iff_norm.1 hz]
      exact mul_le_mul_of_nonneg_left (hC z hz) (zpow_nonneg hr.le _)
  refine (mul_le_mul_of_nonneg_right h (zpow_nonneg hr.le _)).trans (le_of_eq ?_)
  rw [show r * (r ^ (-n - 1) * C) * r ^ n = r ^ (1 : ℤ) * r ^ (-n - 1) * r ^ n * C by
    rw [zpow_one]; ring, ← zpow_add₀ hr.ne', ← zpow_add₀ hr.ne',
    show (1 : ℤ) + (-n - 1) + n = 0 by ring, zpow_zero, one_mul]

end MathlibExt.QDiffSummation
