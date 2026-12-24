import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.Angle1LtPiDivTwo
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 14 of 15: `pi_div_four_lt_angle₂`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pi_div_four_lt_angle₂
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- **`π/4 < angle₂`** — from the angle sum, `angle₁ < π/2` and `angle₃ < π/4`. -/
theorem pi_div_four_lt_angle₂ : π / 4 < fiveTwoTet.angle₂ := by
  have hsum := fiveTwoTet.angle_sum
  have h1 := angle₁_lt_pi_div_two
  have h3 : fiveTwoTet.angle₃ < π / 4 := by
    rw [← zz_arg_eq_angle₃]; exact zz_arg_lt_pi_div_four
  linarith

end QOU.Knot.FiveTwoNinthPower
