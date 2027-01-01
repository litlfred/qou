import QOU.Nuclear.IsospinCountLogShape
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` wrapper for `IsospinCountLogShape`

Specialises `IsospinCountLogShape.log_like_step` and `IsospinCountLogShape.log_like_weight_bounds`
to `Real.log`, and records `FlavourCountEnergy` and `flavourEnergy_bounds`.

Archimedean step: T3 `log_step`. The remaining 2 statement(s) of this file are one per module in the `IsospinCountLogShapeReal/` chain; import `QOU.Transcendental.Nuclear.IsospinCountLogShapeReal.FlavourEnergyBounds` for all of them.

-/

namespace QOU.Nuclear.IsospinCountLogShape

/-- One step of the log ratio: `ln C(2M, M−s−1) = ln C(2M, M−s) + ln((M−s)/(M+s+1))`. -/
theorem log_step (M s : ℕ) (hs : s < M) :
    Real.log ((2 * M).choose (M - (s + 1))) =
      Real.log ((2 * M).choose (M - s)) + Real.log (((M : ℝ) - s) / (M + s + 1)) := by
  have h := log_like_step Real.log (fun _ _ ha hb => Real.log_mul ha.ne' hb.ne') M s hs
    (isUnit_iff_ne_zero.mpr (by positivity))
  simpa only [Ring.inverse_eq_inv', ← div_eq_mul_inv] using h


end QOU.Nuclear.IsospinCountLogShape
