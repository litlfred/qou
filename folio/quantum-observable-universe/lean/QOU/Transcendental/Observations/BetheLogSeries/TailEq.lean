import QOU.Transcendental.Observations.BetheLogSeries
import QOU.Transcendental.Observations.BetheLogSeries.HasSumTail

/-!
# 1S Bethe-log series: `tail_eq`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 tail_eq
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

/-- The same identity with the tail written as one integral of the `k ≥ 2` series:
`Σ_{k≥1} ∫_ε^1 g_k = ∫_ε^1 g_1 + ∫_ε^1 Σ_{k≥2} g_k`, and `g_1 = 16/(1+y)⁵` on `[0, 1)`. -/
theorem tail_eq {ε : ℝ} (hε : 0 < ε) (hε1 : ε ≤ 1) :
    ∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y
      = (∫ y in ε..1, gq 1 y) + ∫ y in ε..1, ∑' n, f1S n y :=
  (hasSum_tail hε hε1).tsum_eq

end QOU.Observations.BetheLogSeries
