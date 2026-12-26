/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.QInt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

set_option autoImplicit false

/-!
# `[n] sinh t = sinh (n t)` at `q = exp t`
-/

namespace QOU.TaylorWoodward

open MathlibExt.QuantumSixJ

/-- `[n]` at `q = exp t` -/
theorem qInt_mul_sinh (t : ℝ) (n : ℕ) :
    qInt (Real.exp t + (Real.exp t)⁻¹) n * Real.sinh t = Real.sinh (n * t) := by
  induction n using Nat.twoStepInduction with
  | zero => simp
  | one => simp
  | more n h0 h1 =>
    have h2 : Real.exp t + (Real.exp t)⁻¹ = 2 * Real.cosh t := by
      rw [← Real.exp_neg, Real.cosh_eq]; ring
    rw [qInt_add_two, sub_mul, mul_assoc, h0, h1, h2]
    have h3 : ((n + 2 : ℕ) : ℝ) * t = ((n + 1 : ℕ) : ℝ) * t + t := by push_cast; ring
    have h4 : (n : ℝ) * t = ((n + 1 : ℕ) : ℝ) * t - t := by push_cast; ring
    rw [h3, h4, Real.sinh_add, Real.sinh_sub]
    ring

end QOU.TaylorWoodward
