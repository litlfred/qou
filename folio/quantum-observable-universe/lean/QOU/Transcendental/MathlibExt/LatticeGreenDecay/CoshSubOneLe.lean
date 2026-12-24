import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Defs
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousDot
import QOU.Transcendental.MathlibExt.LatticeGreenDecay.ContinuousSq
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `cosh_sub_one_le`

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 cosh_sub_one_le
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Real

variable {ι : Type*} [Fintype ι]

theorem cosh_sub_one_le (x : ℝ) : cosh x - 1 ≤ x ^ 2 * exp |x| := by
  have h1 := Complex.norm_exp_sub_sum_le_norm_mul_exp (x : ℂ) 2
  have h2 := Complex.norm_exp_sub_sum_le_norm_mul_exp (-x : ℂ) 2
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, norm_neg, Complex.norm_real,
    Real.norm_eq_abs, sq_abs] at h1 h2
  have e1 : Complex.exp x - (0 + (x : ℂ) ^ 0 / (Nat.factorial 0) + (x : ℂ) ^ 1 / (Nat.factorial 1))
      = ((exp x - 1 - x : ℝ) : ℂ) := by push_cast; simp; ring
  have e2 : Complex.exp (-x) - (0 + (-x : ℂ) ^ 0 / (Nat.factorial 0)
      + (-x : ℂ) ^ 1 / (Nat.factorial 1)) = ((exp (-x) - 1 + x : ℝ) : ℂ) := by
    push_cast; simp; ring
  rw [e1, Complex.norm_real, Real.norm_eq_abs] at h1
  rw [e2, Complex.norm_real, Real.norm_eq_abs] at h2
  rw [cosh_eq]
  linarith [le_abs_self (exp x - 1 - x), le_abs_self (exp (-x) - 1 + x)]

end LatticeGreenDecay
