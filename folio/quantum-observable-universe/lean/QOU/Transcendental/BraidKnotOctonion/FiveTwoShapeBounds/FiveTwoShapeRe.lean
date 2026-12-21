import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

/-!
# `FiveTwoShapeBounds`, step 1 of 6: `fiveTwoShape_re`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_re
-/

namespace QOU.Knot.FiveTwoShapeBounds
open QOU.Knot.FiveTwoVolume

/-! ## §2 — The shape's real and imaginary parts

Both are projections of the explicit `ofRealRoot` witness, so they are definitional. -/

@[simp] theorem fiveTwoShape_re : fiveTwoShape.re = (2 - realRoot) / 2 := by
  simp [fiveTwoShape, saddle, QOU.QBeta.FiveTwoComplexPentagon.SaddleRoots.ofRealRoot]
end QOU.Knot.FiveTwoShapeBounds
