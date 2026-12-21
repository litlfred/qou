import QOU.Transcendental.MathlibExt.ExponentOfConvergence.DivisorBallEq
import QOU.Transcendental.MathlibExt.ExponentOfConvergence

/-!
# `ExponentOfConvergence`, step 3 of 7: `sum_divisor_le_count`

Split from `QOU.Transcendental.MathlibExt.ExponentOfConvergence` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 sum_divisor_le_count
-/

open Real Metric Set Function

namespace ExponentOfConvergence

open JensenZeroCounting
open HadamardFactorization (IsEntireOfOrderLE)

/-- A finite partial sum of orders over points in `‖u‖ ≤ r` is at most `n(r)`. -/
theorem sum_divisor_le_count {f : ℂ → ℂ} (hf : Differentiable ℂ f) {r : ℝ}
    (t : Finset ℂ) (ht : ∀ u ∈ t, u ∈ closedBall (0 : ℂ) r) :
    ∑ u ∈ t, (zeroDivisor f u : ℝ) ≤ count f r := by
  set Dr := MeromorphicOn.divisor f (closedBall (0 : ℂ) r)
  have hanr : AnalyticOnNhd ℂ f (closedBall 0 r) := fun z _ => hf.analyticAt z
  have hnn : ∀ u, (0 : ℝ) ≤ Dr u := fun u => by
    exact_mod_cast MeromorphicOn.AnalyticOnNhd.divisor_nonneg hanr u
  have hfin : Dr.support.Finite := Dr.finiteSupport (isCompact_closedBall 0 _)
  have hsupp : (fun u => (Dr u : ℝ)).support ⊆ ↑(t ∪ hfin.toFinset) := by
    intro u hu
    simp only [Finset.coe_union, Set.Finite.coe_toFinset, mem_union, mem_support]
    right; intro h; simp_all
  rw [count, finsum_eq_sum_of_support_subset _ hsupp]
  calc ∑ u ∈ t, (zeroDivisor f u : ℝ) = ∑ u ∈ t, (Dr u : ℝ) :=
        Finset.sum_congr rfl fun u hu => by rw [divisor_ball_eq hf (ht u hu)]
    _ ≤ ∑ u ∈ t ∪ hfin.toFinset, (Dr u : ℝ) :=
        Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left
          fun u _ _ => hnn u

end ExponentOfConvergence
