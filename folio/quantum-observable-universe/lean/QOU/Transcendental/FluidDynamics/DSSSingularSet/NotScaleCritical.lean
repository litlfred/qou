import QOU.Transcendental.FluidDynamics.DSSSingularSet.Defs
import Mathlib.Tactic

/-!
# `DSSSingularSet`: `dss_not_scaleCritical`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 dss_not_scaleCritical
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

/-- Self-similarity alone does not give the bound: on the plane, `u(t, x) = x₁ / (x₁² - t)` is
backward self-similar for every factor and violates it. -/
theorem dss_not_scaleCritical :
    ∃ u : ℝ → ℝ × ℝ → ℝ, (∀ L : ℝ, 0 < L → IsBackwardDSS u L 0 0) ∧
      ¬ ScaleCriticalBound u 0 0 := by
  refine ⟨fun t x => x.1 / (x.1 ^ 2 - t), fun L hL t ht y => ?_, ?_⟩
  · have : 0 < y.1 ^ 2 - t := by nlinarith [sq_nonneg y.1]
    simp only [zero_add, Prod.smul_fst, smul_eq_mul, zero_sub]
    rw [show (L * y.1) ^ 2 - -(L ^ 2 * -t) = L ^ 2 * (y.1 ^ 2 - t) by ring]
    field_simp
  · rintro ⟨C, hC⟩
    have hN : (1 : ℝ) ≤ |C| + 1 := by linarith [abs_nonneg C]
    set N : ℝ := |C| + 1
    have hN0 : 0 < N := one_pos.trans_le hN
    have hr : 0 < 1 / (2 * N) := by positivity
    have h := hC (-(1 / (2 * N)) ^ 2) (neg_lt_zero.2 (pow_pos hr 2)) (1 / (2 * N), 1)
    have h1 : (1 : ℝ) ≤ ‖((1 / (2 * N), 1) : ℝ × ℝ)‖ := by
      simp [Prod.norm_def]
    have h2 : 1 / (2 * N) / ((1 / (2 * N)) ^ 2 - -(1 / (2 * N)) ^ 2) = N := by
      field_simp; ring
    simp only [zero_add, h2, zero_sub, neg_neg, Real.norm_of_nonneg hN0.le] at h
    have h3 : (1 : ℝ) ≤ ‖((1 / (2 * N), 1) : ℝ × ℝ)‖ ^ 2 + (1 / (2 * N)) ^ 2 := by
      nlinarith [sq_nonneg (1 / (2 * N))]
    have h4 : N ^ 2 ≤ C := le_trans (le_mul_of_one_le_left (sq_nonneg N) h3) h
    have h5 : C < N := (le_abs_self C).trans_lt (lt_add_one _)
    nlinarith

end QOU.FluidDynamics.DSSSingularSet
