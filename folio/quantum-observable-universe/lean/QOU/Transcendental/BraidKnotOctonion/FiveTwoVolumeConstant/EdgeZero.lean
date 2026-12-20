import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeSqEqCube

/-!
# `FiveTwoVolumeConstant`, step 16 of 18: `edge_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 edge_zero
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- **Edge 0** reduces to the saddle cubic: `y²·z′·(z″)⁴ = 1` iff `y² = (1−y)³`. -/
theorem edge_zero :
    fiveTwoShape ^ 2 * (1 / (1 - fiveTwoShape)) * (1 - 1 / fiveTwoShape) ^ 4 = 1 := by
  have hy := fiveTwoShape_ne_zero
  have h1y := one_sub_fiveTwoShape_ne_zero
  field_simp
  linear_combination (norm := ring_nf) (fiveTwoShape - 1) * fiveTwoShape_cubic

end QOU.Knot.FiveTwoVolume
