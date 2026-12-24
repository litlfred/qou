import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.SinGridPos

/-!
# `WhiteheadChainVolume`, step 2 of 14: `whiteheadNum_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 whiteheadNum_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The numerator is positive whenever the window stays inside the grid
    (`k + M ≤ N − 1`). -/
theorem whiteheadNum_pos {N M k : ℕ} (hkM : k + M ≤ N - 1) :
    0 < whiteheadNum N M k := by
  unfold whiteheadNum
  apply Finset.prod_pos
  intro j hj
  obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
  have hsin := sin_grid_pos (N := N) (j := j) (by omega) (by omega)
  positivity

end QOU.Knot.FigureEightVolume
