import QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand.CosThreePiDivFour

/-!
# `WhiteheadSharpBand`, step 20 of 24: `log_two_mul_sqrt_two_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSharpBand.lean`.

Archimedean step: T3 log_two_mul_sqrt_two_div_two
-/

namespace QOU.Knot.FigureEightVolume
open Real BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

theorem log_two_mul_sqrt_two_div_two :
    Real.log (2 * (Real.sqrt 2 / 2)) = Real.log 2 / 2 := by
  rw [show 2 * (Real.sqrt 2 / 2) = Real.sqrt 2 by ring, Real.log_sqrt (by norm_num)]

end QOU.Knot.FigureEightVolume
