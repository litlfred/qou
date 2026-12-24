import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.HasDerivAtWhiteheadFunctional

/-!
# `WhiteheadChainVolume`, step 11 of 14: `whiteheadFunctional_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T1 whiteheadFunctional_zero
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem whiteheadFunctional_zero : whiteheadFunctional 0 = 0 := by
  unfold whiteheadFunctional
  rw [mul_zero, clausen_zero, zero_add, clausen_pi]
  ring

end QOU.Knot.FigureEightVolume
