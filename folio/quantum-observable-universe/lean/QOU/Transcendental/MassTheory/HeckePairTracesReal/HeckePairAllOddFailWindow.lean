import QOU.Transcendental.MassTheory.HeckePairTracesReal.HeckePairOddFailExplicit

/-!
# `HeckePairTracesReal`, step 2 of 4: `hecke_pair_all_odd_fail_window`

Split from `QOU.Transcendental.MassTheory.HeckePairTracesReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HeckePairTracesReal.lean`.

Archimedean step: T3 hecke_pair_all_odd_fail_window
-/

namespace QOU.Mass.HeckePairTraces
section Real
variable (q : ℝ) (hq : 1 < q)
include hq

theorem hecke_pair_all_odd_fail_window
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    LinearMap.trace ℝ _ (heckePrefix q * heckeBond q ^ (k + 1)) < 0 := by
  rw [pair_trace_eq q hq]
  exact QOU.Mass.PairOddWindow.pair42_all_odd_fail_window q hq hlo hhi he

end Real

end QOU.Mass.HeckePairTraces
