import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.G1SCov
import QOU.Transcendental.Observations.BetheLogSeries.IkIntegral

/-!
# 1S Bethe-log series: `I1S_closed`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T3 I1S_closed
-/

namespace QOU.Observations.BetheLogSeries

/-- `I_k` for 1S in closed form, every `k = n + 2 ≥ 2`. -/
theorem I1S_closed (n : ℕ) :
    ∫ y in (0:ℝ)..1, g1S n y = (n + 2) * ∑ j ∈ Finset.range 4, ((Nat.choose 3 j : ℕ) : ℝ) *
      (1 / ((2 * n + 1 + j : ℕ) + 2 : ℝ) - ((n + 1) / (n + 3)) / ((2 * n + 1 + j : ℕ) + 1 : ℝ)
        + ((n + 1) / (n + 3)) * ((n + 1) / (n + 3) - 1) * J (2 * n + 1 + j) ((n + 1) / (n + 3))) := by
  rw [g1S_cov, Ik_integral (2 * n + 1) (by positivity)]

end QOU.Observations.BetheLogSeries
