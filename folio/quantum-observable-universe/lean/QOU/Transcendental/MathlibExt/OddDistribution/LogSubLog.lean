import MathlibExt.OddDistribution
import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# The odd part of `log(1 - e^{2πix})`

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 log_sub_log
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution
variable {f : ℕ} [NeZero f]

/-- `log(1 - e^{2πij/f}) - log(1 - e^{-2πij/f}) = 2πi B₁(j/f)`. -/
theorem log_sub_log (j : ZMod f) :
    log (1 - ZMod.stdAddChar j) - log (1 - ZMod.stdAddChar (-j))
      = 2 * Real.pi * I * ((bernoulliOne j : ℚ) : ℂ) := by
  by_cases hj : j = 0
  · simp [hj, bernoulliOne]
  have hf : (0 : ℝ) < f := Nat.cast_pos.mpr (Nat.pos_of_ne_zero (NeZero.ne f))
  have key : ∀ i : ZMod f, i ≠ 0 → log (1 - ZMod.stdAddChar i)
      = Real.log (2 * Real.sin (Real.pi * (i.val / f))) + ((Real.pi * (i.val / f - 1 / 2) : ℝ) : ℂ) * I := by
    intro i hi
    have hv0 : (0 : ℝ) < i.val := Nat.cast_pos.mpr
      (Nat.pos_of_ne_zero fun h => hi ((ZMod.val_eq_zero i).mp h))
    have hv1 : (i.val : ℝ) < f := Nat.cast_lt.mpr (ZMod.val_lt i)
    set a : ℝ := i.val / f with ha
    have ha0 : 0 < a := div_pos hv0 hf
    have ha1 : a < 1 := (div_lt_one hf).mpr hv1
    have hs : 0 < 2 * Real.sin (Real.pi * a) := mul_pos two_pos (Real.sin_pos_of_pos_of_lt_pi
      (mul_pos Real.pi_pos ha0) (by nlinarith [Real.pi_pos]))
    have he : (1 : ℂ) - ZMod.stdAddChar i
        = exp (Real.log (2 * Real.sin (Real.pi * a)) + ((Real.pi * (a - 1 / 2) : ℝ) : ℂ) * I) := by
      have h1 : (ZMod.stdAddChar i : ℂ) = exp (Real.pi * a * I) * exp (Real.pi * a * I) := by
        have := ZMod.stdAddChar_coe (N := f) (i.val : ℤ)
        rw [Int.cast_natCast, ZMod.natCast_zmod_val] at this
        rw [this, ← exp_add]; congr 1; rw [ha]; push_cast; ring
      have h2 : exp ((((Real.pi * (a - 1 / 2) : ℝ)) : ℂ) * I) = exp (Real.pi * a * I) * -I := by
        rw [show (((Real.pi * (a - 1 / 2) : ℝ)) : ℂ) * I = Real.pi * a * I - Real.pi / 2 * I by
          push_cast; ring, exp_sub, exp_pi_div_two_mul_I, div_I]; ring
      have h3 : exp (Real.pi * a * I) * exp (-(Real.pi * a * I)) = 1 := by
        rw [← exp_add, add_neg_cancel, exp_zero]
      rw [exp_add, ← ofReal_exp, Real.exp_log hs, h2, h1]
      push_cast
      rw [sin]
      rw [neg_mul]
      linear_combination -h3 + (exp (Real.pi * a * I) * exp (-(Real.pi * a * I))
        - exp (Real.pi * a * I) * exp (Real.pi * a * I)) * I_sq
    rw [he, log_exp]
    · simp only [add_im, ofReal_im, mul_im, ofReal_re, I_im, I_re, mul_one, mul_zero, zero_add, add_zero]
      nlinarith [Real.pi_pos]
    · simp only [add_im, ofReal_im, mul_im, ofReal_re, I_im, I_re, mul_one, mul_zero, zero_add, add_zero]
      nlinarith [Real.pi_pos]
  haveI : NeZero j := ⟨hj⟩
  have hsin : Real.sin (Real.pi * ((-j).val / f)) = Real.sin (Real.pi * (j.val / f)) := by
    rw [ZMod.val_neg_of_ne_zero, Nat.cast_sub (ZMod.val_lt j).le, sub_div, div_self hf.ne',
      mul_sub, mul_one, Real.sin_pi_sub]
  rw [key j hj, key (-j) (neg_ne_zero.mpr hj), hsin, ZMod.val_neg_of_ne_zero,
    Nat.cast_sub (ZMod.val_lt j).le, sub_div, div_self hf.ne', bernoulliOne, if_neg hj]
  push_cast
  ring

end OddDistribution
