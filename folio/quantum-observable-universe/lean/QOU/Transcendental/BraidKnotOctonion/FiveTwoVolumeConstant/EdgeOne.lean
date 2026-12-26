import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeZero

/-!
# `FiveTwoVolumeConstant`, step 17 of 18: `edge_one`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 edge_one
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- **Edge 1** holds identically — it is `(z·z′·z″)² = (−1)² = 1`, and needs no
cubic at all. -/
theorem edge_one :
    fiveTwoShape ^ 2 * (1 / (1 - fiveTwoShape)) ^ 2 * (1 - 1 / fiveTwoShape) ^ 2 = 1 := by
  have hy := fiveTwoShape_ne_zero
  have h1y := one_sub_fiveTwoShape_ne_zero
  field_simp
  ring

end QOU.Knot.FiveTwoVolume
