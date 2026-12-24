import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoShapeNeZero

/-!
# `FiveTwoVolumeConstant`, step 14 of 18: `one_sub_fiveTwoShape_ne_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 one_sub_fiveTwoShape_ne_zero
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

theorem one_sub_fiveTwoShape_ne_zero : (1 : ℂ) - fiveTwoShape ≠ 0 :=
  QOU.Core.PositiveImaginaryPart.one_sub_ne_zero_of_map_pos Complex.imAddGroupHom Complex.one_im fiveTwoShape_im_pos

end QOU.Knot.FiveTwoVolume
