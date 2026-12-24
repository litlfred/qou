import QOU.Transcendental.HyperbolicVolume.Cone.VolImageTransH
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric

/-!
# A translation moves high points by small distances

Archimedean step: T3 exists_dist_transH_lt
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Translations have arbitrarily small displacement.** -/
theorem exists_dist_transH_lt (b : ℂ) {ε : ℝ} (hε : 0 < ε) : ∃ p : H3, dist p (transH b p) < ε := by
  have hc : 1 < Real.cosh ε := Real.one_lt_cosh.2 hε.ne'
  obtain ⟨n, hn⟩ := exists_nat_gt (‖b‖ ^ 2 / (Real.cosh ε - 1))
  have hn1 : (0 : ℝ) < n + 1 := by positivity
  refine ⟨⟨0, n + 1, hn1⟩, ?_⟩
  refine (Real.cosh_lt_cosh.1 ?_).trans_eq (abs_of_pos hε) |>.trans_le' (le_abs_self _)
  rw [H3.cosh_dist]
  show 1 + (‖(0 : ℂ) - (0 + b)‖ ^ 2 + ((n + 1 : ℝ) - (n + 1)) ^ 2) / (2 * (n + 1) * (n + 1)) < _
  rw [zero_add, zero_sub, norm_neg, sub_self, ← lt_sub_iff_add_lt', div_lt_iff₀ (by positivity)]
  rw [div_lt_iff₀ (by linarith)] at hn
  have h0 : 0 < Real.cosh ε - 1 := by linarith
  nlinarith [mul_pos h0 hn1, mul_nonneg h0.le (sq_nonneg (n : ℝ)), (Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

end QOU.HyperbolicVolume
