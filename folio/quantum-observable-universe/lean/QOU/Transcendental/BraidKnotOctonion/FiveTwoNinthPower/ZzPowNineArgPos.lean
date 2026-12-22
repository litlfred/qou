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
/-- `0 < arg (z⁹)`: nonneg from `Im (z⁹) > 0`, and nonzero because a zero
argument forces a zero imaginary part. -/
theorem zz_pow_nine_arg_pos : 0 < (zz ^ 9).arg := by
  have him := zz_pow_nine_im_pos
  rcases (Complex.arg_nonneg_iff.mpr him.le).lt_or_eq with h | h
  · exact h
  · exact absurd (Complex.arg_eq_zero_iff.mp h.symm).2 (ne_of_gt him)

end QOU.Knot.FiveTwoNinthPower
