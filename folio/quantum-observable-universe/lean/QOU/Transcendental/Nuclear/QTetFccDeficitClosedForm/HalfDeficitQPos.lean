import QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm.OneSubCosHalfDeficitQ
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Tactic
import QOU.Core.QTetFccDeficitClosedForm

/-!
# `QTetFccDeficitClosedForm`, step 4 of 4: `halfDeficit_q_pos`

Split from `QOU.Transcendental.Nuclear.QTetFccDeficitClosedForm` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 halfDeficit_q_pos
-/

set_option autoImplicit false


namespace QOU.Nuclear.QTetFccDeficitClosedForm


section Real

open Real


/-- **The deficit angle itself is positive away from `q = ±1`.** For real `q ≠ 0` with `q² ≠ 1`,
`[3]_q > 3`, and then `δ/2 = arccos(1/x) − arccos((x−1)/(2x)) > 0` because `arccos` is strictly
decreasing on `[−1, 1]` and `1/x < (x−1)/(2x)` exactly when `x > 3`. -/
theorem halfDeficit_q_pos (q : ℝ) (hq : q ≠ 0) (hq1 : q ^ 2 ≠ 1) :
    0 < halfDeficit (qInt3 q) := by
  have h3 := qInt3_sub_three q (isUnit_iff_ne_zero.mpr hq)
  rw [Ring.inverse_eq_inv'] at h3
  have hh : q - q⁻¹ ≠ 0 := by
    intro h
    apply hq1
    have : q = q⁻¹ := sub_eq_zero.mp h
    have hqq : q * q = 1 := by
      calc q * q = q * q⁻¹ := by rw [← this]
        _ = 1 := mul_inv_cancel₀ hq
    nlinarith [hqq]
  have hx3 : 3 < qInt3 q := by
    have : 0 < (q - q⁻¹) ^ 2 := by positivity
    linarith
  set x := qInt3 q
  have hx0 : 0 < x := by linarith
  have hlt : 1 / x < (x - 1) / (2 * x) := by
    rw [div_lt_div_iff₀ hx0 (by linarith)]; nlinarith
  have ha1 : -1 ≤ 1 / x := by have : 0 < 1 / x := by positivity
                              linarith
  have hb2 : (x - 1) / (2 * x) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
  unfold halfDeficit
  have := Real.arccos_lt_arccos ha1 hlt hb2
  linarith


end Real
end QOU.Nuclear.QTetFccDeficitClosedForm
