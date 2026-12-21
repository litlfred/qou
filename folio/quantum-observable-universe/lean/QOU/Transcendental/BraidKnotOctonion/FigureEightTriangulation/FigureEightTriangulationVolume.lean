import QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation
import QOU.Transcendental.BraidKnotOctonion.IdealTriangulation.VolumeConst
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Core.EisensteinShape

/-!
# `FigureEightTriangulation`, step 2 of 2: `figureEightTriangulation_volume`

Split from `QOU.Transcendental.BraidKnotOctonion.FigureEightTriangulation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 figureEightTriangulation_volume
-/


namespace QOU.Knot.FigureEightTri

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.MathlibExt


/-- **`volume (4₁ triangulation) = VOL_4_1`.**

Direct from `blochWigner_lob_exp`: the shape is on the unit circle, so its volume
is `Cl₂(π/3)` with no further work, and there are two of them. -/
theorem figureEightTriangulation_volume :
    figureEightTriangulation.volume = QOU.Knot.FigureEightVolume.VOL_4_1 := by
  unfold figureEightTriangulation QOU.Knot.FigureEightVolume.VOL_4_1
  rw [IdealTriangulation.volume_const]
  show (2 : ℝ) * IdealTetrahedron.volume regularTet = _
  unfold IdealTetrahedron.volume regularTet
  show (2 : ℝ) * BlochWigner_lob w = _
  unfold w
  rw [QOU.Knot.Kummer.blochWigner_lob_exp (by positivity) (by linarith [Real.pi_pos])]

/-! ### The gluing equations

SnapPy's two 4₁ **edge** equations are `[2,1,0, 2,1,0]` and `[0,1,2, 0,1,2]`.
With both shapes `w` and parameters `(w, 1/(1−w), 1 − 1/w)`, they read
`w⁴/(1−w)² = 1` and `((1−w)/w²)² = 1`, and **both reduce to `w² − w + 1 = 0`** —
the shape's minimal polynomial, exactly as 5₂'s reduce to its cubic.

They hold for every root of `w² − w + 1` in every commutative ring:
`QOU.Core.EisensteinShape.edge_zero` and `edge_one`, with inverses by `Ring.inverse`.
For the complex shape `e^{iπ/3}` they read, with `1/x` for `x⁻¹`: -/

example : w ^ 4 * (1 / (1 - w)) ^ 2 = 1 := by
  simpa only [Ring.inverse_eq_inv, one_div] using QOU.Core.EisensteinShape.edge_zero w_sq_sub

example : ((1 / (1 - w)) * (1 - 1 / w) ^ 2) ^ 2 = 1 := by
  simpa only [Ring.inverse_eq_inv, one_div] using QOU.Core.EisensteinShape.edge_one w_sq_sub


end QOU.Knot.FigureEightTri
