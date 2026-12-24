import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.ClausenThreePiDivTwo

/-!
# `WhiteheadSaddleClausen`, step 5 of 28: `integral_B_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 integral_B_zero
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- The `−log(2 sin(π u))` piece: `∫_0^{1/2} log(2 sin(π u)) du = 0`
    (`= −clausen(π)/(2π)` and `clausen π = 0`). -/
theorem integral_B_zero :
    (∫ u in (0:ℝ)..(1/2:ℝ), Real.log (2 * Real.sin (π * u))) = 0 := by
  rw [integral_log_two_sin_pi (1/2), show 2 * (π * (1/2:ℝ)) = π by ring,
      QOU.Knot.clausen_pi]
  simp

end QOU.Knot.WhiteheadSaddle
