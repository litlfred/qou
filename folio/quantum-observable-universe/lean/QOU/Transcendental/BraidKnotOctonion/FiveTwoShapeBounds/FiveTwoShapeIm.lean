import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeRe
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

/-!
# `FiveTwoShapeBounds`, step 2 of 6: `fiveTwoShape_im`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_im
-/

namespace QOU.Knot.FiveTwoShapeBounds
open QOU.Knot.FiveTwoVolume

@[simp] theorem fiveTwoShape_im :
    fiveTwoShape.im = Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8) / 2 := by
  simp [fiveTwoShape, saddle, QOU.QBeta.FiveTwoComplexPentagon.SaddleRoots.ofRealRoot]
end QOU.Knot.FiveTwoShapeBounds
