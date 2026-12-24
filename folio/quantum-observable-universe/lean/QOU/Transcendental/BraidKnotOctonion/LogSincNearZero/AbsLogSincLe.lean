import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.NegSqDivThreeLeLogSinc

/-!
# `LogSincNearZero`, step 3 of 12: `abs_logSinc_le`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 abs_logSinc_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The two-sided statement, packaged: `logSinc` is `O(x²)` near `0`, which is
all `qou-mlgp` (A) needs from the left endpoint. -/
theorem abs_logSinc_le {x : ℝ} (hx : 0 < x) (hx1 : x ≤ 1) :
    |logSinc x| ≤ x ^ 2 / 3 := by
  have hxpi : x < π := lt_of_le_of_lt hx1 (by linarith [Real.two_le_pi])
  rw [abs_le]
  exact ⟨neg_sq_div_three_le_logSinc hx hx1,
    le_trans (logSinc_nonpos hx hxpi) (by positivity)⟩

end QOU.Knot.FigureEightVolume
