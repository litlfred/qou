/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Exponential

/-!
# `x^{2k} e^{−a x²} ≤ k!/a^k`

From `y^k/k! ≤ e^y` at `y = a x²`.  The even case of the uniform polynomial-Gaussian bound
(stage 3 of the 4₁ `1/N` fixed-order cut, `docs/audits/2026-12-18-fourone-one-over-n-cut-plan.md`).

Archimedean step: T3 pow_two_mul_mul_exp_le
-/

namespace MathlibExt

open Real

/-- `x^{2k} e^{−a x²} ≤ k!/a^k` for `a > 0`. -/
theorem pow_two_mul_mul_exp_le {a : ℝ} (ha : 0 < a) (k : ℕ) (x : ℝ) :
    x ^ (2 * k) * Real.exp (-a * x ^ 2) ≤ (k.factorial : ℝ) / a ^ k := by
  have hy : 0 ≤ a * x ^ 2 := by positivity
  have h := Real.pow_div_factorial_le_exp (a * x ^ 2) hy k
  have hf : (0 : ℝ) < k.factorial := by exact_mod_cast k.factorial_pos
  have hak : 0 < a ^ k := pow_pos ha k
  have he : Real.exp (-a * x ^ 2) * Real.exp (a * x ^ 2) = 1 := by
    rw [← Real.exp_add]; simp
  rw [div_le_iff₀ hf] at h
  rw [le_div_iff₀ hak]
  have hpow : x ^ (2 * k) * a ^ k = (a * x ^ 2) ^ k := by rw [mul_pow, pow_mul]; ring
  calc x ^ (2 * k) * Real.exp (-a * x ^ 2) * a ^ k
      = (a * x ^ 2) ^ k * Real.exp (-a * x ^ 2) := by rw [← hpow]; ring
    _ ≤ (Real.exp (a * x ^ 2) * k.factorial) * Real.exp (-a * x ^ 2) :=
        mul_le_mul_of_nonneg_right h (Real.exp_pos _).le
    _ = k.factorial := by
        calc Real.exp (a * x ^ 2) * k.factorial * Real.exp (-a * x ^ 2)
            = (Real.exp (-a * x ^ 2) * Real.exp (a * x ^ 2)) * k.factorial := by ring
          _ = k.factorial := by rw [he, one_mul]

end MathlibExt
