import QOU.Transcendental.MassTheory.HeckePairTracesReal.HeckePairAllOddFailWindow

/-!
# `HeckePairTracesReal`, step 3 of 4: `orth_pair_odd_fail_explicit`

Split from `QOU.Transcendental.MassTheory.HeckePairTracesReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeckePairTracesReal.lean`.

Archimedean step: T3 orth_pair_odd_fail_explicit
-/

namespace QOU.Mass.HeckePairTraces

section Orth

variable [QOU.Core.EuclideanSqrt ℝ] (q : ℝ) (hq : 1 < q)
include hq

theorem orth_pair_odd_fail_explicit {k : ℕ} (he : Even k)
    (hk : QOU.Mass.PairOddBound.pairThreshold ((q - q⁻¹) ^ 2) < k) :
    LinearMap.trace ℝ _ (orthPrefix q * orthBond q ^ (k + 1)) < 0 := by
  rw [orth_trace_eq q hq]; exact hecke_pair_odd_fail_explicit q hq he hk

end Orth
end QOU.Mass.HeckePairTraces
