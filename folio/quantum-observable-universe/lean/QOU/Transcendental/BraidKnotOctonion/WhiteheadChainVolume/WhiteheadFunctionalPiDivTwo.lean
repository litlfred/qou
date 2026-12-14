import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadFunctionalZero

/-!
# `WhiteheadChainVolume`, step 12 of 14: `whiteheadFunctional_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T1 whiteheadFunctional_pi_div_two
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem whiteheadFunctional_pi_div_two : whiteheadFunctional (π / 2) = 0 := by
  unfold whiteheadFunctional
  rw [show (2:ℝ) * (π / 2) = π by ring, clausen_pi,
    show π + π = 2 * π by ring, clausen_two_pi]
  ring

end QOU.Knot.FigureEightVolume
