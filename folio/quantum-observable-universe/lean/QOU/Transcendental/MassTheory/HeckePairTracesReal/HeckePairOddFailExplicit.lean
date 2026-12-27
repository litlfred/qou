import QOU.Core.HeckeBlockPairTraces
import QOU.Transcendental.MassTheory.PairOddWindowReal

/-!
# `HeckePairTracesReal`, step 1 of 4: `hecke_pair_odd_fail_explicit`

Split from `QOU.Transcendental.MassTheory.HeckePairTracesReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeckePairTracesReal.lean`.

Archimedean step: T3 hecke_pair_odd_fail_explicit
-/

namespace QOU.Mass.HeckePairTraces

section Real

variable (q : ℝ) (hq : 1 < q)
include hq

theorem hecke_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    LinearMap.trace ℝ _ (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]; exact QOU.Mass.PairOddBound.pair42_odd_fail_explicit q hq he hk

end Real
end QOU.Mass.HeckePairTraces
