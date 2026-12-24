import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.PiDivSixLtZzArg
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 6 of 15: `zz_pow_nine_arg_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zz_pow_nine_arg_pos
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- `0 < arg (z⁹)`: `4 Im (z⁹) = y(8 − 6x)` with `3x < 4`; so `arg (z⁹)` is nonneg, and nonzero because a zero
argument forces a zero imaginary part. -/
theorem zz_pow_nine_arg_pos : 0 < (zz ^ 9).arg := by
  have him : 0 < (zz ^ 9).im := by
    have h := QOU.Core.FiveTwoShapeRoot.four_mul_pow_nine Complex.I_sq two_mul_zz.2 two_mul_zz.1
    set x := fiveTwoRootData.x
    set y := fiveTwoRootData.y
    have e : 4 * zz ^ 9 = ((-3 * (x ^ 2 - y ^ 2) + 8 * x - 8 : ℝ) : ℂ)
        + ((y * (8 - 6 * x) : ℝ) : ℂ) * Complex.I := by rw [h]; push_cast; ring
    have him := congrArg Complex.im e
    simp only [Complex.add_im, Complex.ofReal_im, Complex.im_ofReal_mul, Complex.I_im, mul_one, zero_add] at him
    have e4 : (4 * zz ^ 9).im = 4 * (zz ^ 9).im := by simp
    rw [e4] at him
    nlinarith [mul_pos fiveTwoRootData.y_pos (sub_pos.2 fiveTwoRootData.three_x_lt_four)]
  rcases (Complex.arg_nonneg_iff.mpr him.le).lt_or_eq with h | h
  · exact h
  · exact absurd (Complex.arg_eq_zero_iff.mp h.symm).2 (ne_of_gt him)

end QOU.Knot.FiveTwoNinthPower
