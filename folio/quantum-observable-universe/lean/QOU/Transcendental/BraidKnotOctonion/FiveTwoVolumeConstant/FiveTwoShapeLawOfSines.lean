import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeAnglesSum

/-!
# `FiveTwoVolumeConstant`, step 6 of 18: `fiveTwoShape_law_of_sines`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_law_of_sines
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- The ideal-tetrahedron law of sines at the 5₂ shape:
`‖y₁‖ = sin θ₂ / sin θ₃`. -/
theorem fiveTwoShape_law_of_sines :
    ‖fiveTwoShape‖ = Real.sin (tetAngle₂ fiveTwoShape) / Real.sin (tetAngle₃ fiveTwoShape) :=
  QOU.Knot.IdealTet.norm_eq_sin_div_sin fiveTwoShape_im_pos

end QOU.Knot.FiveTwoVolume
