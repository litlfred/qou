import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadKashaevPos

/-!
# `WhiteheadChainVolume`, step 6 of 14: `whiteheadTerm_le_whiteheadKashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 whiteheadTerm_le_whiteheadKashaev
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Single-term floor: each term bounds the sum below (the lower-envelope
    hook for the W5 squeeze). -/
theorem whiteheadTerm_le_whiteheadKashaev {N M k : ℕ} (h2M : 2 * M ≤ N - 1)
    (hk : k ∈ Finset.range (M + 1)) :
    whiteheadTerm N M k ≤ whiteheadKashaev N M := by
  unfold whiteheadKashaev
  apply Finset.single_le_sum (f := whiteheadTerm N M) _ hk
  intro i hi
  have hi' := Finset.mem_range.mp hi
  exact (whiteheadTerm_pos (by omega)).le

end QOU.Knot.FigureEightVolume
