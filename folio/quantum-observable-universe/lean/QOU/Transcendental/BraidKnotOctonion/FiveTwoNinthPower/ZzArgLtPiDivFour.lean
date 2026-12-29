import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.ZzArgEqArctan
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 4 of 15: `zz_arg_lt_pi_div_four`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zz_arg_lt_pi_div_four
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- `arg z < π/4`, from `Im z < Re z`. -/
theorem zz_arg_lt_pi_div_four : zz.arg < π / 4 := by
  have h1 := congrArg Complex.re two_mul_zz.1
  have h2 := congrArg Complex.im two_mul_zz.1
  simp at h1 h2
  have hre : 0 < zz.re := by linarith [fiveTwoRootData.x_pos]
  have hlt : zz.im / zz.re < 1 := (div_lt_one hre).mpr (by linarith [fiveTwoRootData.y_lt_x])
  rw [zz_arg_eq_arctan, ← Real.arctan_one]
  exact Real.arctan_strictMono hlt

end QOU.Knot.FiveTwoNinthPower
