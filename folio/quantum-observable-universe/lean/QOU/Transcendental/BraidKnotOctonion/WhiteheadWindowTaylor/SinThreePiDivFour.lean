import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.TwoLogTwoSinPiDivFour

/-!
# `WhiteheadWindowTaylor`, step 6 of 16: `sin_three_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T1 sin_three_pi_div_four
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem sin_three_pi_div_four : Real.sin (3 * π / 4) = Real.sin (π / 4) := by
  rw [show 3 * π / 4 = π - π / 4 by ring, Real.sin_pi_sub]

end QOU.Knot.WhiteheadInner
