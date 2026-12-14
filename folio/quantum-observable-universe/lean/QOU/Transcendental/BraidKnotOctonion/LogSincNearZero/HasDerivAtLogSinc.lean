import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.SinSubMulCosLt

/-!
# `LogSincNearZero`, step 6 of 12: `hasDerivAt_logSinc`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 hasDerivAt_logSinc
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- `logSinc′ x = cos x/sin x − 1/x` on `(0, π)`. -/
theorem hasDerivAt_logSinc {x : ℝ} (hx : 0 < x) (hxpi : x < π) :
    HasDerivAt logSinc (Real.cos x / Real.sin x - 1 / x) x := by
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have h1 : HasDerivAt (fun y : ℝ => Real.log (Real.sin y))
      (Real.cos x / Real.sin x) x := (Real.hasDerivAt_sin x).log (ne_of_gt hsin)
  have h2 : HasDerivAt (fun y : ℝ => Real.log y) (1 / x) x := by
    have h := Real.hasDerivAt_log (ne_of_gt hx)
    rwa [← one_div] at h
  exact h1.sub h2

end QOU.Knot.FigureEightVolume
