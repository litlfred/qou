/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# The Chernoff bound at distance `4 √(N log N)`

With `t = 4 √(N log N)` the Chernoff bound `e^{N-α} (α/N)^N` is at most `1/N²` at `α = N + t`, and
at `α = N - t` when `t ≤ N`.

Put `u = t / N`, so that `N u² = 16 log N`. The bound is the exponential of `N (log (1 + u) - u)`,
respectively `N (log (1 - u) + u)`. For `u ≥ 0` one has `log (1 + u) ≤ u - u² / (2 (1 + u))`, which
is `x ≤ sinh x` at `x = log (1 + u)`, and `u ≤ 3` for every `N`; so the first exponent is at most
`- N u² / 8 = - 2 log N`. For `0 ≤ u < 1` the logarithmic series gives `log (1 - u) ≤ - u - u² / 2`,
so the second is at most `- N u² / 2 = - 8 log N`.

Archimedean step: T3 chernoff_exponent (bounds for the real logarithm).
-/

set_option autoImplicit false

namespace MathlibExt.DePoissonization

/-- **The Chernoff bound at distance `4 √(N log N)` from the mean is at most `1 / N²`.** -/
theorem chernoff_exponent {N : ℕ} (hN : 0 < N) {t : ℝ} (ht : t = 4 * √(N * Real.log N)) :
    Real.exp (N - (N + t)) * ((N + t) / N) ^ N ≤ 1 / (N : ℝ) ^ 2 ∧
    (t ≤ N → Real.exp (N - (N - t)) * ((N - t) / N) ^ N ≤ 1 / (N : ℝ) ^ 2) := by
  have hN' : (0 : ℝ) < N := Nat.cast_pos.mpr hN
  have hN1 : (1 : ℝ) ≤ N := Nat.one_le_cast.mpr hN
  have hlog : 0 ≤ Real.log N := Real.log_nonneg hN1
  have ht0 : 0 ≤ t := by rw [ht]; positivity
  have ht2 : t ^ 2 = 16 * (N * Real.log N) := by
    rw [ht, mul_pow, Real.sq_sqrt (by positivity)]; norm_num
  obtain ⟨u, hu⟩ : ∃ u, u = t / N := ⟨_, rfl⟩
  have hut : t = N * u := by rw [hu]; field_simp
  have hu0 : 0 ≤ u := by rw [hu]; positivity
  have hNu : N * u ^ 2 = 16 * Real.log N := by
    have h : (N : ℝ) * (N * u ^ 2) = N * (16 * Real.log N) := by rw [hut] at ht2; linarith
    exact mul_left_cancel₀ hN'.ne' h
  have hu3 : u ≤ 3 := by
    have h1 : Real.log N ≤ 2 * (√N - 1) := by
      have h := Real.log_le_sub_one_of_pos (Real.sqrt_pos.mpr hN')
      rw [Real.log_sqrt hN'.le] at h
      linarith
    have h2 : (√N) ^ 2 = N := Real.sq_sqrt hN'.le
    have h3 : N * u ^ 2 ≤ N * 9 := by
      rw [hNu]
      nlinarith [sq_nonneg (9 * √N - 16)]
    have h4 := le_of_mul_le_mul_left h3 hN'
    nlinarith
  have hpow : 1 / (N : ℝ) ^ 2 = Real.exp (-(2 * Real.log N)) := by
    rw [Real.exp_neg, two_mul, Real.exp_add, Real.exp_log hN', one_div, sq]
  have key : ∀ y : ℝ, 0 < y → y ^ N = Real.exp (N * Real.log y) := fun y hy => by
    rw [Real.exp_nat_mul, Real.exp_log hy]
  rw [hpow]
  constructor
  · have h1u : (0 : ℝ) < 1 + u := by linarith
    have hsinh := Real.self_le_sinh_iff.mpr (Real.log_nonneg (by linarith : (1 : ℝ) ≤ 1 + u))
    rw [Real.sinh_log h1u] at hsinh
    have hl : Real.log (1 + u) ≤ u - u ^ 2 / 8 := by
      refine hsinh.trans ?_
      have h2 : (1 + u)⁻¹ * (1 + u) = 1 := inv_mul_cancel₀ h1u.ne'
      have h3 : 0 < (1 + u)⁻¹ := inv_pos.mpr h1u
      have h4 : (1 + u)⁻¹ = 1 - u + u ^ 2 * (1 + u)⁻¹ := by
        linear_combination (1 - u) * h2
      have h5 : (1 : ℝ) / 4 ≤ (1 + u)⁻¹ := by
        rw [one_div]; exact inv_anti₀ h1u (by linarith)
      nlinarith [mul_le_mul_of_nonneg_left h5 (sq_nonneg u)]
    rw [show ((N : ℝ) + t) / N = 1 + u by rw [hut]; field_simp, key _ h1u, ← Real.exp_add]
    refine Real.exp_le_exp.mpr ?_
    have := mul_le_mul_of_nonneg_left hl hN'.le
    rw [hut]
    linarith
  · intro htN
    have hu1 : u ≤ 1 := by rw [hu]; exact (div_le_one hN').mpr htN
    rw [show ((N : ℝ) - t) / N = 1 - u by rw [hut]; field_simp]
    rcases hu1.lt_or_eq with hlt | rfl
    · have h1u : (0 : ℝ) < 1 - u := by linarith
      have hs := Real.hasSum_pow_div_log_of_abs_lt_one (by rwa [abs_of_nonneg hu0])
      have h2 := sum_le_hasSum (Finset.range 2) (fun n _ => by positivity) hs
      simp only [Finset.sum_range_succ, Finset.sum_range_zero] at h2
      norm_num at h2
      rw [key _ h1u, ← Real.exp_add]
      refine Real.exp_le_exp.mpr ?_
      have := mul_le_mul_of_nonneg_left h2 hN'.le
      rw [hut]
      linarith
    · rw [sub_self, zero_pow hN.ne', mul_zero]
      exact (Real.exp_pos _).le

end MathlibExt.DePoissonization
