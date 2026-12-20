import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant

/-!
# `FiveTwoVolumeConstant`, step 2 of 18: `fiveTwoShape_cubic`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_cubic
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

theorem fiveTwoShape_cubic :
    fiveTwoShape ^ 3 - 2 * fiveTwoShape ^ 2 + 3 * fiveTwoShape - 1 = 0 :=
  saddle.cubic_a

end QOU.Knot.FiveTwoVolume
