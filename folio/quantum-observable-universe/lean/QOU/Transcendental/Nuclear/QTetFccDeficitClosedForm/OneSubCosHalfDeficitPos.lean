import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic
import QOU.Core.QTetFccDeficitClosedForm

/-!
# `QTetFccDeficitClosedForm`, step 2 of 4: `one_sub_cos_half_deficit_pos`

Split from `QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_sub_cos_half_deficit_pos
-/

set_option autoImplicit false


namespace QOU.Nuclear.QTetFccDeficitClosedForm


section Real

open Real


/-- The deficit is strictly positive away from `x = 3`. -/
theorem one_sub_cos_half_deficit_pos (x : ℝ) (hx : 1 ≤ x) (h3 : x ≠ 3) :
    0 < 1 - cos (halfDeficit x) := by
  rw [one_sub_cos_half_deficit x hx]
  have : 0 < (x - 3) ^ 2 := by
    have : x - 3 ≠ 0 := sub_ne_zero.mpr h3
    positivity
  have := D_pos x hx
  positivity


end Real
end QOU.Nuclear.QTetFccDeficitClosedForm
