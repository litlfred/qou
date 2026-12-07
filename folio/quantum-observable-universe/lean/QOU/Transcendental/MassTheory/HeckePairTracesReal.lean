import QOU.Core.HeckeBlockPairTraces
import QOU.Transcendental.MassTheory.PairOddWindowReal

/-!
# QOU.Transcendental.MassTheory.HeckePairTracesReal — the `logb` threshold and the `√19` window

The algebraic `(4,2)` pair traces live in `QOU.Core.HeckeBlockPairTraces` (bean `qou-tnz3`,
batch 2). This file keeps the two real-place statements on top of them, for the Young and the
orthogonal models: the explicit threshold `pairThreshold`, a `Real.logb`
(`QOU.Mass.PairOddBound.pair42_odd_fail_explicit`), and the window
`(√19 − 3)/2 ≤ (q − q⁻¹)² ≤ √3 − 1` (`QOU.Mass.PairOddWindow.pair42_all_odd_fail_window`).

Archimedean step: T2 hecke_pair_odd_fail_explicit (the threshold is a `Real.logb`)
-/

namespace QOU.Mass.HeckePairTraces

section Real

variable (q : ℝ) (hq : 1 < q)
include hq

theorem hecke_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]; exact QOU.Mass.PairOddBound.pair42_odd_fail_explicit q hq he hk

theorem hecke_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]
  exact QOU.Mass.PairOddWindow.pair42_all_odd_fail_window q hq hlo hhi he

end Real

section Orth

variable [QOU.Core.EuclideanSqrt ℝ] (q : ℝ) (hq : 1 < q)
include hq

theorem orth_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_odd_fail_explicit q hq he hk

theorem orth_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_all_odd_fail_window q hq hlo hhi he

end Orth

end QOU.Mass.HeckePairTraces
