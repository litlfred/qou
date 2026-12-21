import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.FiveTwoShapeRePos
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 11 of 15: `fiveTwoShape_im_gt_re`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_im_gt_re
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

/-- `Im y₁ > Re y₁` — the Core inequality `2 − t < s` (reduced, `s² − (2 − t)² = 2t² + 4`)
read through the bridge `fiveTwoRootData`. -/
theorem fiveTwoShape_im_gt_re : fiveTwoShape.re < fiveTwoShape.im := by
  have h := fiveTwoRootData.two_sub_t_lt_s
  dsimp only [fiveTwoRootData] at h
  rw [fiveTwoShape_re, fiveTwoShape_im]
  linarith

end QOU.Knot.FiveTwoNinthPower
