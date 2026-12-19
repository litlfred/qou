import QOU.Observations.BetheLogSpectralChart
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Bethe-log chart: the Lyman gap in logarithms

The archimedean half of `QOU.Observations.BetheLogSpectralChart`, kept behind `QOU/Transcendental/` (transcendental boundary,
owner 2026-11-27): one archimedean step per module. The algebraic identity it reads is `bound_gap`.

Archimedean step: T3 bound_gap_log
-/

namespace QOU.Observations.BetheLogSpectralChart

/-- `ln(1 − 1/m²) = ln(1 − 1/m) + ln(1 + 1/m)` for `m > 1`. -/
theorem bound_gap_log (m : ℝ) (hm : 1 < m) :
    Real.log (1 - 1 / m ^ 2) = Real.log (1 - 1 / m) + Real.log (1 + 1 / m) := by
  have m0 : (0 : ℝ) < m := by linarith
  have h1 : 1 - 1 / m ≠ 0 := by
    have : 1 / m < 1 := by rw [div_lt_one m0]; exact hm
    linarith
  have h2 : 1 + 1 / m ≠ 0 := by
    have : 0 < 1 / m := by positivity
    linarith
  rw [← Real.log_mul h1 h2]
  congr 1; field_simp; ring

end QOU.Observations.BetheLogSpectralChart
