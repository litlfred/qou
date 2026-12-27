import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The factor of the dual series, `(1/(i r))^{3/2}` at `r = 1/(2 M n)`

A step of `KashaevGrowth`.

Archimedean step: T2 flip_power
-/

set_option autoImplicit false

open Complex
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

/-- The power `(1/(i r))^{3/2}` at `r = 1/(2 M n)`. -/
theorem flip_power {M n : ℝ} (hM : 0 < M) (hn : 0 < n) :
    1 / (2 * Real.sqrt 2 * M ^ 2) * (1 / (I * (1 / (2 * M * n) : ℝ))) ^ (3 / 2 : ℂ) * M =
      Real.sqrt M * (n ^ (3 / 2 : ℝ) : ℝ) * exp (-(3 * π / 4) * I) := by
  have h1 : (1 / (I * (1 / (2 * M * n) : ℝ)) : ℂ) = ((2 * M * n : ℝ) : ℂ) * -I := by
    have : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
    have : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    push_cast; field_simp; linear_combination I_sq
  have h2 : (-I : ℂ) ^ (3 / 2 : ℂ) = exp (-(3 * π / 4) * I) := by
    rw [cpow_def_of_ne_zero (neg_ne_zero.2 I_ne_zero), log_neg_I]; congr 1; ring
  have h3 : ((2 * M * n : ℝ) : ℂ) ^ (3 / 2 : ℂ) = (((2 * M * n) ^ (3 / 2 : ℝ) : ℝ) : ℂ) := by
    rw [ofReal_cpow (by positivity)]; push_cast; rfl
  have h4 : (2 * M * n) ^ (3 / 2 : ℝ) = 2 * Real.sqrt 2 * (M * Real.sqrt M) * n ^ (3 / 2 : ℝ) := by
    have h5 : ∀ x : ℝ, 0 < x → x ^ (3 / 2 : ℝ) = x * Real.sqrt x := fun x hx => by
      rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add hx, Real.rpow_one, ← Real.sqrt_eq_rpow]
    rw [Real.mul_rpow (by positivity) hn.le, Real.mul_rpow (by norm_num) hM.le, h5 2 (by norm_num), h5 M hM]
  have h8 : (((2 * M * n : ℝ) : ℂ) * -I) ^ (3 / 2 : ℂ) = ((2 * M * n : ℝ) : ℂ) ^ (3 / 2 : ℂ) * (-I) ^ (3 / 2 : ℂ) := by
    have hp : 0 < 2 * M * n := by positivity
    have hp' : ((2 * M * n : ℝ) : ℂ) ≠ 0 := by exact_mod_cast hp.ne'
    rw [cpow_def_of_ne_zero (mul_ne_zero hp' (neg_ne_zero.2 I_ne_zero)), log_ofReal_mul hp (neg_ne_zero.2 I_ne_zero),
      cpow_def_of_ne_zero hp', cpow_def_of_ne_zero (neg_ne_zero.2 I_ne_zero), ← exp_add, ofReal_log hp.le, add_mul]
  rw [h1, h8, h2, h3, h4]
  have h6 : (Real.sqrt 2 : ℂ) ≠ 0 := by exact_mod_cast (Real.sqrt_pos.2 two_pos).ne'
  have h7 : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
  push_cast; field_simp

end QOU.MassTheory.CrewPartialTheta
