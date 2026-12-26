/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.NormStepLe
import QOU.Transcendental.MathlibExt.DampedRecursion

/-!
# The characteristic function of the content sum against a Gaussian

Archimedean step: T3 `norm_charPlancherel_sub_le`

For `s² n ≤ 2`, the characteristic function `Φ_n(s)` of the content sum under the Plancherel measure
differs from `e^{−s² n(n−1)/4}` by at most `(5/3)|s|√n + s² n/4`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification

/-- **The characteristic function of the content sum.** -/
theorem norm_charPlancherel_sub_le {n : ℕ} (hn : 0 < n) {s : ℝ} (hs : s ^ 2 * n ≤ 2) :
    ‖charPlancherel n s - (Real.exp (-(s ^ 2 * n * (n - 1) / 4)) : ℂ)‖ ≤
      5 / 3 * (|s| * √n) + s ^ 2 * n / 4 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hr : 0 < √(n : ℝ) := Real.sqrt_pos.2 hn0
  have hr2 : √(n : ℝ) ^ 2 = n := Real.sq_sqrt hn0.le
  have h00 : charPlancherel 0 s = 1 := by
    have h := sum_dim_sq 0
    have hc : ∀ μ : PartitionIndex 0, contentSum μ.1 = 0 := fun μ => by
      rw [contentSum, card_eq_zero.1 μ.2, sum_empty]
    rw [charPlancherel]
    simp only [hc, Int.cast_zero, mul_zero, Complex.ofReal_zero, zero_mul, Complex.exp_zero,
        mul_one]
    have h1 : (∑ μ : PartitionIndex 0, (dimS μ.1 : ℂ) ^ 2) =
        ((0).factorial : ℕ) := by exact_mod_cast h
    rw [h1]; simp
  rw [← two_mul_sum_range]
  have hle : ∀ q < n, (q : ℝ) ≤ n := fun q hq => by exact_mod_cast hq.le
  have hsq := sq_nonneg s
  refine MathlibExt.norm_sub_exp_le (fun q => charPlancherel q s) (fun q => s ^ 2 * q / 2)
    (by positivity) (by positivity) h00 (fun q _ => by positivity)
    (fun q hq => ?_) (fun q hq => ?_) fun q hq => ?_
  · have := mul_le_mul_of_nonneg_left (hle q hq) hsq
    linarith
  · have := mul_le_mul_of_nonneg_left (hle q hq) hsq
    linarith
  · rcases eq_or_ne s 0 with rfl | hs0
    · have h1 := norm_step_le q 0 one_pos
      simpa using h1
    have hs1 : 0 < |s| := abs_pos.2 hs0
    refine (norm_step_le q s (ε := 5 * (|s| * √n)) (by positivity)).trans ?_
    have e1 : s ^ 4 = |s| ^ 4 := by rw [← abs_pow, abs_of_nonneg (by positivity)]
    have e2 : 24 * (q : ℝ) ^ 2 * s ^ 4 / (5 * (|s| * √n)) =
        24 / 5 * (|s| ^ 3 * q) * (q / √n) := by rw [e1]; field_simp
    have h3 : (q : ℝ) / √n ≤ √n := by
      rw [div_le_iff₀ hr, ← sq, hr2]; exact hle q hq
    have h4 : 24 / 5 * (|s| ^ 3 * q) * (q / √n) ≤ 24 / 5 * (|s| ^ 3 * q) * √n := by gcongr
    rw [e2, ← sq_abs s]
    nlinarith [mul_nonneg (mul_nonneg (pow_nonneg hs1.le 3) (Nat.cast_nonneg (α := ℝ) q)) hr.le]

end QOU.BraidKnot.PlancherelContentMoments
