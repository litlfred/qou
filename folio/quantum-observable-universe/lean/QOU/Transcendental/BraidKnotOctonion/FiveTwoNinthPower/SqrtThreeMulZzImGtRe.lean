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

theorem sqrt_three_mul_zz_im_gt_re : zz.re < Real.sqrt 3 * zz.im := by
  have hd := disc_pos'
  have hsq : Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8) ^ 2
      = 3 * realRoot ^ 2 - 4 * realRoot + 8 := Real.sq_sqrt hd.le
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have h3p : (0:ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hb := branch_lower
  have hc := realRoot_cubic
  refine lt_of_pow_lt_pow_left₀ 2
    (mul_nonneg (Real.sqrt_nonneg 3) zz_im_pos.le) ?_
  have e1 : (Real.sqrt 3 * zz.im) ^ 2 = 3 * zz.im ^ 2 := by rw [mul_pow, h3]
  have e2 : (realRoot * Real.sqrt (3 * realRoot ^ 2 - 4 * realRoot + 8) / 2) ^ 2
      = realRoot ^ 2 * (3 * realRoot ^ 2 - 4 * realRoot + 8) / 4 := by
    rw [div_pow, mul_pow, hsq]; ring
  rw [e1, zz_re_eq, zz_im_eq, e2]
  nlinarith [hb, hc]

end QOU.Knot.FiveTwoNinthPower
