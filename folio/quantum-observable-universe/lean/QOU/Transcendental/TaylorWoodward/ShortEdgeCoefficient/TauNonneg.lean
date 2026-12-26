/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShortEdgeCoefficient.CoshSubSqLe

set_option autoImplicit false

/-!
# The outer coefficients of the recurrence near a short edge: `tau_nonneg`
-/

namespace QOU.TaylorWoodward

noncomputable section

theorem tau_nonneg {x h : ℝ} (hx : 0 < x) (hh : 0 < x + 2 * h) : 0 ≤ edgeRatio x h := by
  refine mul_nonneg ?_ (Real.sqrt_nonneg _)
  have q := Real.sinh_pos_iff.2 hx
  have a : -Real.sinh x ≤ Real.sinh h := by
    rw [← Real.sinh_neg]; exact Real.sinh_le_sinh.2 (by linarith)
  have b : (Real.sinh x + Real.sinh h) / Real.sinh x = 1 + Real.sinh h / Real.sinh x := by
    rw [add_div, div_self q.ne']
  rw [← b]; exact div_nonneg (by linarith) q.le

end

end QOU.TaylorWoodward
