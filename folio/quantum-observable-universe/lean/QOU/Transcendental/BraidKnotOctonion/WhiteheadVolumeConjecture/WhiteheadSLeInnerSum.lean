import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.WhiteheadInnerSumPos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 5 of 11: `whiteheadS_le_innerSum`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadS_le_innerSum
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


/-- **Lower-envelope brick** (lower half of the E1 `log sup ≤ log Σ` squeeze).  The
    inner sum dominates any single term `S_{n,k}`, so `log` of the sum is at
    least `log S_{n,k}` for the discrete saddle index `k* = ⌊N / 4⌋` (Whitehead
    closed-form critical point `x* = 1/4`, `y* = π/4` from
    `WhiteheadChainVolume.whiteheadFunctional_le`), pushing the growth up to the volume. -/
theorem whiteheadS_le_innerSum {N n k : ℕ} (hN : 2 ≤ N) (hk : k < N - n) :
    whiteheadS N n k ≤ whiteheadInnerSum N n := by
  unfold whiteheadInnerSum
  refine Finset.single_le_sum (f := fun k => whiteheadS N n k) ?_ (Finset.mem_range.mpr hk)
  intro i hi
  have : i < N - n := Finset.mem_range.mp hi
  exact le_of_lt (whiteheadS_pos hN (by omega))


end QOU.Knot.WhiteheadVC
