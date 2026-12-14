import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.SinThreePiDivFour

/-!
# `WhiteheadSharpBand`, step 19 of 24: `cos_three_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 cos_three_pi_div_four
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

theorem cos_three_pi_div_four : Real.cos (3 * π / 4) = -(Real.sqrt 2 / 2) := by
  rw [show 3 * π / 4 = π - π / 4 by ring, Real.cos_pi_sub, Real.cos_pi_div_four]

end QOU.Knot.FigureEightVolume
