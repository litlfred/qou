import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.VOL52TwoForms

/-!
# `FiveTwoVolumeConstant`, step 5 of 18: `fiveTwoShape_angles_sum`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_angles_sum
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- The three dihedral angles of the 5₂ tetrahedron sum to `π` — a consistency
check that `fiveTwoShape` is a genuine ideal-tetrahedron shape. -/
theorem fiveTwoShape_angles_sum :
    tetAngle₁ fiveTwoShape + tetAngle₂ fiveTwoShape + tetAngle₃ fiveTwoShape = π :=
  tetAngles_sum_eq_pi _ fiveTwoShape_im_pos

end QOU.Knot.FiveTwoVolume
