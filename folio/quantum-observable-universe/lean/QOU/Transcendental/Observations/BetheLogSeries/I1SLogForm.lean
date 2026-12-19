import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.I1SClosed

/-!
# 1S Bethe-log series: `I1S_log_form`

Each level of the 1S series is exact in `ℚ + ℚ·ln r_k`: `I_k = aRat n + bLog n · ln r_k` with
`k = n + 2` and `r_k = 2k/(k−1)`. One archimedean statement per module (transcendental
per-theorem strangler).

Archimedean step: T2 I1S_log_form
-/

namespace QOU.Observations.BetheLogSeries

/-- `I_k = aRat n + bLog n · ln r_k`, every `k = n + 2 ≥ 2`, with `aRat n, bLog n ∈ ℚ`. -/
theorem I1S_log_form (n : ℕ) :
    ∫ y in (0:ℝ)..1, g1S n y = (aRat n : ℝ) + (bLog n : ℝ) * Real.log (rArg n) := by
  have hn1 : ((n : ℝ) + 1) ≠ 0 := by positivity
  have hn3 : ((n : ℝ) + 3) ≠ 0 := by positivity
  have hl : (1 + ((n : ℝ) + 1) / (n + 3)) / ((n + 1) / (n + 3)) = ((rArg n : ℚ) : ℝ) := by
    simp only [rArg]; push_cast; field_simp; ring
  rw [I1S_closed]
  simp only [J, hl, aRat, bLog, alphaQ]
  push_cast
  simp only [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Finset.mul_sum]
  ring

end QOU.Observations.BetheLogSeries
