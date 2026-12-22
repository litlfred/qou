import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.WhiteheadSLeInnerSum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 6 of 11: `whiteheadInnerSum_le_card_nsmul`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadInnerSum_le_card_nsmul
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


/-- **Upper-envelope brick** (upper half of the E1 squeeze).  The inner sum is
    at most the term count `(N − n)` times the largest term, so `log` of the
    sum exceeds `log(max term)` by at most `log(N − n) ≤ log N` — the `± log N`
    slack that vanishes under `(2π/N)·(·)`. -/
theorem whiteheadInnerSum_le_card_nsmul {N n : ℕ}
    {M : ℝ} (hM : ∀ k, k < N - n → whiteheadS N n k ≤ M) :
    whiteheadInnerSum N n ≤ (N - n) • M := by
  unfold whiteheadInnerSum
  calc ∑ k ∈ Finset.range (N - n), whiteheadS N n k
      ≤ ∑ _k ∈ Finset.range (N - n), M := by
        apply Finset.sum_le_sum
        intro k hk; exact hM k (Finset.mem_range.mp hk)
    _ = (N - n) • M := by rw [Finset.sum_const, Finset.card_range]


end QOU.Knot.WhiteheadVC
