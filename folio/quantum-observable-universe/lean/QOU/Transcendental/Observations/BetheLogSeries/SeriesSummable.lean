import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.HasSumDecomp

/-!
# 1S Bethe-log series: `series_summable`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 series_summable
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

/-- `Σ_{k≥1} (2/k − I_k)` converges, `I_k = ∫₀¹ g_k`. -/
theorem series_summable :
    Summable fun n : ℕ => 2 / ((n : ℝ) + 1) - ∫ y in (0:ℝ)..1, gq (n + 1) y :=
  (hasSum_decomp (ε := 1 / 4) (by norm_num) (by norm_num)).summable

end QOU.Observations.BetheLogSeries
