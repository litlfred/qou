import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.ZzArgLtPiDivFour
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 5 of 15: `pi_div_six_lt_zz_arg`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pi_div_six_lt_zz_arg
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- `π/6 < arg z`, from `√3·Im z > Re z` — i.e. `Im/Re > tan (π/6) = 1/√3`. -/
theorem pi_div_six_lt_zz_arg : π / 6 < zz.arg := by
  have hre : 0 < zz.re := by
    have h := congrArg Complex.re two_mul_zz.1
    simp at h
    linarith [fiveTwoRootData.x_pos]
  have h3p : (0:ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hgt : Real.tan (π / 6) < zz.im / zz.re := by
    rw [Real.tan_pi_div_six, lt_div_iff₀ hre, div_mul_eq_mul_div,
      div_lt_iff₀ h3p]
    nlinarith [sqrt_three_mul_zz_im_gt_re, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3), h3p]
  have hpi := Real.pi_pos
  calc π / 6 = Real.arctan (Real.tan (π / 6)) := by
        rw [Real.arctan_tan (by nlinarith) (by nlinarith)]
    _ < Real.arctan (zz.im / zz.re) := Real.arctan_strictMono hgt
    _ = zz.arg := zz_arg_eq_arctan.symm

/-! ## §7 — The angle bound

`arg (z⁹) = 9 · arg z` in `Real.Angle`, i.e. modulo `2π`.  The window of §6 puts
`9 · arg z` in `(3π/2, 9π/4)`, strictly inside `(π, 3π)`, so the winding number
is forced to be exactly one and `arg (z⁹) = 9·arg z − 2π`.  Positivity of the
left side is then `arg z > 2π/9`. -/

end QOU.Knot.FiveTwoNinthPower
