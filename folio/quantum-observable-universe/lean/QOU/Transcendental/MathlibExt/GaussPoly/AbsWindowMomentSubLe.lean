/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.AbsGaussWindowSubSqrtLe
import QOU.Transcendental.MathlibExt.GaussPoly.IntervalMomentRecursion
import QOU.Transcendental.MathlibExt.GaussPoly.IntegralMulExpNegMulSq

/-!
# Window Gaussian moments against their whole-line values, every order

For `a > 0` and `α < 0 < β`, `|∫_α^β x^i e^{−a x²} dx − μ_i| ≤ gaussMomentErr a α β i`, where

* `μ_0 = √(π/a)`, `μ_1 = 0`, `μ_{i+2} = (i+1)/(2a) · μ_i` (so `μ_{2j} = (2j−1)!!/(2a)^j · √(π/a)`);
* the error obeys the same recursion plus the endpoint bracket `(|β|^{i+1}e^{−aβ²} + |α|^{i+1}e^{−aα²})/(2a)`,
  starting from the two Gaussian tails at `i = 0` and the exact odd base at `i = 1`.

Every error term carries a factor `e^{−aα²}` or `e^{−aβ²}`: on a window reaching into the Gaussian
tail all of them are exponentially small.  Stage 3 of the 4₁ `1/N` fixed-order cut.

Archimedean step: T3 abs_window_moment_sub_le
-/

namespace MathlibExt

open Real MeasureTheory intervalIntegral

/-- Whole-line Gaussian moments `∫_ℝ x^i e^{−a x²}`, by their recursion. -/
noncomputable def gaussMomentLine (a : ℝ) : ℕ → ℝ
  | 0 => √(π / a)
  | 1 => 0
  | i + 2 => ((i : ℝ) + 1) / (2 * a) * gaussMomentLine a i

/-- The window error of the `i`-th moment. -/
noncomputable def gaussMomentErr (a α β : ℝ) : ℕ → ℝ
  | 0 => Real.exp (-a * β ^ 2) / (a * β) + Real.exp (-a * α ^ 2) / (a * (-α))
  | 1 => (Real.exp (-a * β ^ 2) + Real.exp (-a * α ^ 2)) / (2 * a)
  | i + 2 => ((i : ℝ) + 1) / (2 * a) * gaussMomentErr a α β i
      + (|β| ^ (i + 1) * Real.exp (-a * β ^ 2) + |α| ^ (i + 1) * Real.exp (-a * α ^ 2))
        / (2 * a)

theorem abs_window_moment_sub_le {a α β : ℝ} (ha : 0 < a) (hα : α < 0) (hβ : 0 < β) (i : ℕ) :
    |(∫ x in α..β, x ^ i * Real.exp (-a * x ^ 2)) - gaussMomentLine a i|
      ≤ gaussMomentErr a α β i := by
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    match i, ih with
    | 0, _ =>
        simp only [pow_zero, one_mul, gaussMomentLine, gaussMomentErr]
        exact abs_gauss_window_sub_sqrt_le ha hα hβ
    | 1, _ =>
        simp only [pow_one, gaussMomentLine, gaussMomentErr, sub_zero]
        rw [integral_mul_exp_neg_mul_sq ha.ne' α β, abs_div,
          abs_of_pos (by positivity : (0:ℝ) < 2 * a), abs_neg]
        gcongr
        refine (abs_sub _ _).trans ?_
        rw [abs_of_pos (Real.exp_pos _), abs_of_pos (Real.exp_pos _)]
    | j + 2, ih =>
        have hj := ih j (by omega)
        rw [integral_pow_add_two_mul_exp_neg_mul_sq ha.ne' j α β]
        simp only [gaussMomentLine, gaussMomentErr]
        have h2a : (0:ℝ) < 2 * a := by positivity
        have hc : (0:ℝ) ≤ ((j : ℝ) + 1) / (2 * a) := by positivity
        have hkey : (((j : ℝ) + 1) * (∫ x in α..β, x ^ j * Real.exp (-a * x ^ 2))
              - (β ^ (j + 1) * Real.exp (-a * β ^ 2) - α ^ (j + 1) * Real.exp (-a * α ^ 2)))
              / (2 * a) - ((j : ℝ) + 1) / (2 * a) * gaussMomentLine a j
            = ((j : ℝ) + 1) / (2 * a)
                * ((∫ x in α..β, x ^ j * Real.exp (-a * x ^ 2)) - gaussMomentLine a j)
              - (β ^ (j + 1) * Real.exp (-a * β ^ 2) - α ^ (j + 1) * Real.exp (-a * α ^ 2))
                / (2 * a) := by
          field_simp; ring
        rw [hkey]
        refine (abs_sub _ _).trans (add_le_add ?_ ?_)
        · rw [abs_mul, abs_of_nonneg hc]
          exact mul_le_mul_of_nonneg_left hj hc
        · rw [abs_div, abs_of_pos h2a]
          gcongr
          refine (abs_sub _ _).trans ?_
          rw [abs_mul, abs_mul, abs_pow, abs_pow, abs_of_pos (Real.exp_pos _),
            abs_of_pos (Real.exp_pos _)]

end MathlibExt
