import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadDenPos

/-!
# `WhiteheadChainVolume`, step 4 of 14: `whiteheadTerm_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 whiteheadTerm_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Every term `S_{M,k}` with an in-grid window is strictly positive —
    no vanishing terms, no sign analysis (contrast the Borromean carrier). -/
theorem whiteheadTerm_pos {N M k : ℕ} (hkM : k + M ≤ N - 1) :
    0 < whiteheadTerm N M k :=
  div_pos (whiteheadNum_pos hkM) (whiteheadDen_pos (by omega))

end QOU.Knot.FigureEightVolume
