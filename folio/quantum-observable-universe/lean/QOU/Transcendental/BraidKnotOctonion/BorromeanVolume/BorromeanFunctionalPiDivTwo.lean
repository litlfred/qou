import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.HasDerivAtBorromeanFunctional

/-!
# `BorromeanVolume`, step 10 of 18: `borromeanFunctional_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 borromeanFunctional_pi_div_two
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem borromeanFunctional_pi_div_two : borromeanFunctional (π / 2) = 0 := by
  unfold borromeanFunctional
  rw [show (2:ℝ) * (π / 2) = π by ring,
    show (4:ℝ) * (π / 2) - 2 * π = 0 by ring, clausen_pi, clausen_zero]
  ring
end QOU.Knot.FigureEightVolume
