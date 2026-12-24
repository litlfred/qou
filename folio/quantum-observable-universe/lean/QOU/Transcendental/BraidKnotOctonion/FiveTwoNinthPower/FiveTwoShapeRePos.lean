import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.TwoPiDivNineLtAngle3
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 10 of 15: `fiveTwoShape_re_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_re_pos
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
theorem fiveTwoShape_re_pos : 0 < fiveTwoShape.re := by
  rw [fiveTwoShape_re]; have := realRoot_spec.2.1; linarith

end QOU.Knot.FiveTwoNinthPower
