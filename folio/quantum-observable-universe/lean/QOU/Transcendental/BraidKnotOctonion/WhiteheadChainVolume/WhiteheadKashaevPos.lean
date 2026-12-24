import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadTermPos

/-!
# `WhiteheadChainVolume`, step 5 of 14: `whiteheadKashaev_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 whiteheadKashaev_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The Whitehead-chain sum is positive** (`2M ≤ N − 1`, satisfied by the
    chain instance `N = 2M+1`) — `log` of it is well-defined, the floor the
    W5 squeeze stands on. -/
theorem whiteheadKashaev_pos {N M : ℕ} (h2M : 2 * M ≤ N - 1) :
    0 < whiteheadKashaev N M := by
  unfold whiteheadKashaev
  apply Finset.sum_pos
  · intro k hk
    have hk' := Finset.mem_range.mp hk
    exact whiteheadTerm_pos (by omega)
  · exact ⟨0, Finset.mem_range.mpr (by omega)⟩

end QOU.Knot.FigureEightVolume
