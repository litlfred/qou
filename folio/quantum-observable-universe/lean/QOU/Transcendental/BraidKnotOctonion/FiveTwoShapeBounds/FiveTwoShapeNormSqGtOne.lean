import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeImBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant
import QOU.Transcendental.BraidKnotOctonion.FiveTwoVolumeConstant.EdgeTwo
import QOU.Core.FiveTwoShapeRoot

/-!
# `FiveTwoShapeBounds`, step 6 of 6: `fiveTwoShape_normSq_gt_one`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 fiveTwoShape_normSq_gt_one
-/

namespace QOU.Knot.FiveTwoShapeBounds
open QOU.Knot.FiveTwoVolume

/-- **`normSq y₁ > 1`, i.e. `|y₁| > 1`** — recorded because it closes the obvious
shortcut: the `Li₂` power series does **not** converge at `y₁`, which is why the corpus
uses the extended `cLiTwoExt`, and why a naive dilogarithm partial sum cannot be used to
bound `VOL_5_2`. Anyone reaching for one will find it diverges. -/
theorem fiveTwoShape_normSq_gt_one : (1 : ℝ) < Complex.normSq fiveTwoShape := by
  have hre := fiveTwoShape_re_bounds.1
  have him := fiveTwoShape_im_bounds.1
  have hre0 : (0 : ℝ) < fiveTwoShape.re := lt_trans (by norm_num) hre
  have him0 : (0 : ℝ) < fiveTwoShape.im := lt_trans (by norm_num) him
  rw [Complex.normSq_apply]
  nlinarith [hre, him, hre0, him0]

end QOU.Knot.FiveTwoShapeBounds
