import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.WhiteheadFunctional2Le

/-!
# `WhiteheadMajorantRate`, step 9 of 14: `whiteheadFunctional2_saddle`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T1 whiteheadFunctional2_saddle
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The saddle value: `g(π, π/2) = 4·clausen(π/2)` (antisymmetry at `3π/2`). -/
theorem whiteheadFunctional2_saddle :
    whiteheadFunctional2 π (π / 2) = 4 * clausen (π / 2) := by
  have hpi := Real.pi_pos
  unfold whiteheadFunctional2
  have h32 : clausen (π + π / 2) = -clausen (π / 2) := by
    have h := clausen_two_pi_sub_eq (x := π / 2) (by positivity) (by linarith)
    rw [show 2 * π - π / 2 = π + π / 2 by ring] at h
    linarith [h]
  rw [clausen_pi, h32]
  ring

end QOU.Knot.FigureEightVolume
