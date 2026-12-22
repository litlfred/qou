import QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `WhiteheadVolumeConjecture`, step 2 of 11: `whiteheadS_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadS_pos
-/


namespace QOU.Knot.WhiteheadVC

open Real Finset


/-- **Positive-sum brick.** The van der Veen kernel `whiteheadS N n k` is
    strictly positive on the summation range `k + n ≤ N − 1` — the positivity
    that the volume-conjecture squeeze proof rests on (analogue of
    `FigureEightVolume.kashaevProd_pos`). -/
theorem whiteheadS_pos {N n k : ℕ} (hN : 2 ≤ N) (hkn : k + n ≤ N - 1) :
    0 < whiteheadS N n k := by
  unfold whiteheadS
  apply Finset.prod_pos
  intro j hj
  obtain ⟨hj1, hjn⟩ := Finset.mem_Icc.mp hj
  exact whiteheadS_factor_pos hN hj1 hjn hkn


end QOU.Knot.WhiteheadVC
