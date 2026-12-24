import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 2 of 15: `sqrt_three_mul_zz_im_gt_re`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sqrt_three_mul_zz_im_gt_re
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

/-- `Re z < √3·Im z`: the Core inequality `x² < 3y²` for `2z = x + y·i`. -/
theorem sqrt_three_mul_zz_im_gt_re : zz.re < Real.sqrt 3 * zz.im := by
  have hre := congrArg Complex.re two_mul_zz.1
  have him := congrArg Complex.im two_mul_zz.1
  simp at hre him
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h : fiveTwoRootData.x < Real.sqrt 3 * fiveTwoRootData.y := by
    refine lt_of_pow_lt_pow_left₀ 2 (mul_nonneg (Real.sqrt_nonneg 3) fiveTwoRootData.y_pos.le) ?_
    rw [mul_pow, h3]
    exact fiveTwoRootData.x_sq_lt
  rw [← hre, ← him] at h
  linarith

end QOU.Knot.FiveTwoNinthPower
