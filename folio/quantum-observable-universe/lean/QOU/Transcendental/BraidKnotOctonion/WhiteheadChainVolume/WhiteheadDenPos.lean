import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadNumPos

/-!
# `WhiteheadChainVolume`, step 3 of 14: `whiteheadDen_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 whiteheadDen_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The denominator is positive for `M ≤ N − 1`. -/
theorem whiteheadDen_pos {N M : ℕ} (hM : M ≤ N - 1) :
    0 < whiteheadDen N M := by
  unfold whiteheadDen
  apply Finset.prod_pos
  intro j hj
  obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
  have hsin := sin_grid_pos (N := N) (j := j) hj1 (by omega)
  positivity

end QOU.Knot.FigureEightVolume
