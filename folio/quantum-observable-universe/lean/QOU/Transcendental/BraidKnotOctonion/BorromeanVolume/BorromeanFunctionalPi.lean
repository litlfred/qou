import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.BorromeanFunctionalPiDivTwo

/-!
# `BorromeanVolume`, step 11 of 18: `borromeanFunctional_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanFunctional_pi
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem borromeanFunctional_pi : borromeanFunctional π = 0 := by
  unfold borromeanFunctional
  rw [show (4:ℝ) * π - 2 * π = 2 * π by ring, clausen_two_pi]
  ring
end QOU.Knot.FigureEightVolume
