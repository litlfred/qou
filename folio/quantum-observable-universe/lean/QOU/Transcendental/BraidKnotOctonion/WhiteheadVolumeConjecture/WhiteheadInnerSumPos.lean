import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.WhiteheadSLog
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 4 of 11: `whiteheadInnerSum_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadInnerSum_pos
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


theorem whiteheadInnerSum_pos {N n : ℕ} (hN : 2 ≤ N) (hn : n < N) :
    0 < whiteheadInnerSum N n := by
  unfold whiteheadInnerSum
  apply Finset.sum_pos
  · intro k hk
    have hk' : k < N - n := Finset.mem_range.mp hk
    have hkn : k + n ≤ N - 1 := by omega
    exact whiteheadS_pos hN hkn
  · exact ⟨0, Finset.mem_range.mpr (by omega)⟩


end QOU.Knot.WhiteheadVC
