import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.OneSubFiveTwoShapeNeZero

/-!
# `FiveTwoVolumeConstant`, step 15 of 18: `fiveTwoShape_sq_eq_cube`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_sq_eq_cube
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- The branch form of the cubic: `y² = (1−y)³`. -/
theorem fiveTwoShape_sq_eq_cube : fiveTwoShape ^ 2 = (1 - fiveTwoShape) ^ 3 :=
  (FiveTwo.cubic_iff_sq_eq_cube _).mp fiveTwoShape_cubic

end QOU.Knot.FiveTwoVolume
