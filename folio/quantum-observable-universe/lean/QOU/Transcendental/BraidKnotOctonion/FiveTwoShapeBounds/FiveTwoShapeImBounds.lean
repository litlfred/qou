import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeReBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

/-!
# `FiveTwoShapeBounds`, step 5 of 6: `fiveTwoShape_im_bounds`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_im_bounds
-/

namespace QOU.Knot.FiveTwoShapeBounds
open QOU.Knot.FiveTwoVolume

/-- `13/10 < Im(y₁) < 132/100`. Strictly positive, and bounded away from `0` by an
explicit rational — which `fiveTwoShape_im_pos` alone does not give. -/
theorem fiveTwoShape_im_bounds :
    (13 / 10 : ℝ) < fiveTwoShape.im ∧ fiveTwoShape.im < (33 / 25 : ℝ) := by
  have h := fiveTwoRootData.s_bounds
  dsimp only [fiveTwoRootData] at h
  rw [fiveTwoShape_im]
  exact ⟨by linarith [h.1], by linarith [h.2]⟩
end QOU.Knot.FiveTwoShapeBounds
