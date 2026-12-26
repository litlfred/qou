/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShortEdgeCoefficient.SinhHalfSqLe

set_option autoImplicit false

/-!
# The outer coefficients of the recurrence near a short edge: `cosh_sub_sq_le`
-/

namespace QOU.TaylorWoodward

noncomputable section

theorem cosh_sub_sq_le (u : ℝ) {v : ℝ} (hv : Real.sinh v ^ 2 ≤ 1) :
    Real.cosh (u - v) ^ 2 ≤ 8 * Real.cosh u ^ 2 := by
  have k1 := Real.cosh_sq u
  have k2 := Real.cosh_sq v
  have e : Real.cosh (u - v) = Real.cosh u * Real.cosh v - Real.sinh u * Real.sinh v := Real.cosh_sub _ _
  have a : Real.cosh (u - v) ^ 2 ≤ 2 * ((Real.cosh u * Real.cosh v) ^ 2 + (Real.sinh u * Real.sinh v) ^ 2) := by
    rw [e]; nlinarith [sq_nonneg (Real.cosh u * Real.cosh v + Real.sinh u * Real.sinh v)]
  rw [mul_pow, mul_pow, k2, show Real.sinh u ^ 2 = Real.cosh u ^ 2 - 1 by linarith] at a
  nlinarith [mul_le_mul_of_nonneg_left hv (sq_nonneg (Real.cosh u)), sq_nonneg (Real.sinh v)]

end

end QOU.TaylorWoodward
