import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit.SumLogTwoSinSplit
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import QOU.Transcendental.MathlibExt.TrapezoidRule
import QOU.Transcendental.MathlibExt.SinCubeBounds
import QOU.Transcendental.MathlibExt.SinCubeBounds.MulCubeCosLtSinCube
import QOU.Transcendental.MathlibExt.CompositeEulerMaclaurin

/-!
# `LogSincNearZero`, step 1 of 12: `logSinc_nonpos`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 logSinc_nonpos
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- `logSinc x ≤ 0` on `(0, π)` — immediate from `sin x < x`. -/
theorem logSinc_nonpos {x : ℝ} (hx : 0 < x) (hxpi : x < π) : logSinc x ≤ 0 := by
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have hlt : Real.sin x < x := Real.sin_lt hx
  have := Real.log_lt_log hsin hlt
  simp only [logSinc]
  linarith

end QOU.Knot.FigureEightVolume
