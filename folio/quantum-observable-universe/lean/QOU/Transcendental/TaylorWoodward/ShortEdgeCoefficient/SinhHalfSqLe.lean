/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.ShortEdgeCoefficient.TauSq

set_option autoImplicit false

/-!
# The outer coefficients of the recurrence near a short edge: `sinh_half_sq_le`
-/

namespace QOU.TaylorWoodward

noncomputable section

theorem sinh_half_sq_le {h : ℝ} (h1 : |h| ≤ 1) : Real.sinh (h / 2) ^ 2 ≤ h ^ 2 := by
  have b : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → Real.sinh (t / 2) ≤ t := by
    intro t t0 t1
    have e1 := Real.exp_bound_div_one_sub_of_interval (x := t / 2) (by linarith) (by linarith)
    have e2 := Real.add_one_le_exp (-(t / 2))
    rw [Real.sinh_eq]
    have e3 : 1 / (1 - t / 2) ≤ 1 + t := by
      rw [div_le_iff₀ (by linarith)]; nlinarith
    linarith
  refine sq_le_sq.2 ?_
  rw [Real.abs_sinh, abs_div, abs_two]
  exact b _ (abs_nonneg h) h1

end

end QOU.TaylorWoodward
