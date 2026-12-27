import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.SqrtThreeMulZzImGtRe
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 3 of 15: `zz_arg_eq_arctan`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zz_arg_eq_arctan
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- `arg z = arctan (Im z / Re z)`, valid because `Re z > 0` puts `arg z` in
`(−π/2, π/2)` where `arctan` inverts `tan`. -/
theorem zz_arg_eq_arctan : zz.arg = Real.arctan (zz.im / zz.re) := by
  have hre : 0 < zz.re := by
    have h := congrArg Complex.re two_mul_zz.1
    simp at h
    linarith [fiveTwoRootData.x_pos]
  have h : |zz.arg| < π / 2 :=
    Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre)
  rw [abs_lt] at h
  rw [← Complex.tan_arg, Real.arctan_tan h.1 h.2]

end QOU.Knot.FiveTwoNinthPower
