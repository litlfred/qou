import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoTriangulationTetTwo

/-!
# `FiveTwoVolumeConstant`, step 10 of 18: `fiveTwoTriangulation_middle_shape`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoTriangulation_middle_shape
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- The middle tetrahedron's shape is `1/(1 − y₁)`, matching SnapPy. -/
theorem fiveTwoTriangulation_middle_shape :
    ((fiveTwoTriangulation.tet 1).shape : ℂ) = 1 / (1 - fiveTwoShape) := rfl

end QOU.Knot.FiveTwoVolume
