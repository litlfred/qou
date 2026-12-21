import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.FiveTwoTriangulationVolume

/-!
# `FiveTwoVolumeConstant`, step 12 of 18: `fiveTwoTriangulation_volume_dilog`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoTriangulation_volume_dilog
-/

namespace QOU.Knot.FiveTwoVolume

open Real Complex QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.QBeta.FiveTwoComplexPentagon

/-- And in dilogarithm form. -/
theorem fiveTwoTriangulation_volume_dilog :
    fiveTwoTriangulation.volume
      = 3 * ((QOU.MathlibExt.cLiTwoExt fiveTwoShape).im
        + Real.log ‖fiveTwoShape‖ * Complex.arg (1 - fiveTwoShape)) := by
  rw [fiveTwoTriangulation_volume, VOL_5_2_eq_dilog]

end QOU.Knot.FiveTwoVolume
