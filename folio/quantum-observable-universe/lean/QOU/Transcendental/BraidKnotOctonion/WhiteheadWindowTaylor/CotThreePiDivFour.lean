import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.CotPiDivFour

/-!
# `WhiteheadWindowTaylor`, step 8 of 16: `cot_three_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T1 cot_three_pi_div_four
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem cot_three_pi_div_four : Real.cos (3 * π / 4) / Real.sin (3 * π / 4) = -1 := by
  rw [sin_three_pi_div_four, show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub,
    Real.cos_pi_div_four, Real.sin_pi_div_four]
  have : (0 : ℝ) < √2 / 2 := by positivity
  field_simp

end QOU.Knot.WhiteheadInner
