import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.VOL52EqDilog

/-!
# `FiveTwoVolumeConstant`, step 4 of 18: `VOL_5_2_two_forms`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 VOL_5_2_two_forms
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- Both forms at once, as the pair a reader most likely wants. -/
theorem VOL_5_2_two_forms :
    VOL_5_2 = 3 * (Lob (tetAngle₁ fiveTwoShape) + Lob (tetAngle₂ fiveTwoShape)
        + Lob (tetAngle₃ fiveTwoShape))
      ∧ VOL_5_2 = 3 * ((QOU.MathlibExt.cLiTwoExt fiveTwoShape).im
        + Real.log ‖fiveTwoShape‖ * Complex.arg (1 - fiveTwoShape)) :=
  ⟨rfl, VOL_5_2_eq_dilog⟩

end QOU.Knot.FiveTwoVolume
