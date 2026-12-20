import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm.OneSubCosHalfDeficitPos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic
import QOU.Core.QTetFccDeficitClosedForm

/-!
# `QTetFccDeficitClosedForm`, step 3 of 4: `one_sub_cos_half_deficit_q`

Split from `QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_sub_cos_half_deficit_q
-/

set_option autoImplicit false


namespace QOU.Nuclear.QTetFccDeficitClosedForm


section Real

open Real


/-- **In the q-variables.** For real `q ≠ 0`, with `h = q − q⁻¹`:
`1 − cos(δ/2) = h⁴ / (2 D([3]_q))`. -/
theorem one_sub_cos_half_deficit_q (q : ℝ) (hq : q ≠ 0) :
    1 - cos (halfDeficit (qInt3 q)) = (q - q⁻¹) ^ 4 / (2 * D (qInt3 q)) := by
  have hx : 1 ≤ qInt3 q := by
    unfold qInt3
    rw [Ring.inverse_eq_inv']
    have : 0 ≤ q ^ 2 + q⁻¹ ^ 2 := by positivity
    linarith
  have h3 := qInt3_sub_three q (isUnit_iff_ne_zero.mpr hq)
  rw [Ring.inverse_eq_inv'] at h3
  rw [one_sub_cos_half_deficit _ hx, h3]
  ring


end Real
end QOU.Nuclear.QTetFccDeficitClosedForm
