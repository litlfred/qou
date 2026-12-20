import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.PiDivFourLtAngle2
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 15 of 15: `all_angles_gt_two_pi_div_nine`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 all_angles_gt_two_pi_div_nine
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

/-- **All three dihedral angles exceed `2π/9`** — so the chord bound's
hypothesis holds for the minimum, whichever it is. -/
theorem all_angles_gt_two_pi_div_nine :
    2 * Real.pi / 9 < fiveTwoTet.angle₁ ∧
    2 * Real.pi / 9 < fiveTwoTet.angle₂ ∧
    2 * Real.pi / 9 < fiveTwoTet.angle₃ := by
  have hpi := Real.pi_pos
  refine ⟨?_, ?_, two_pi_div_nine_lt_angle₃⟩
  · have := pi_div_four_lt_angle₁; linarith
  · have := pi_div_four_lt_angle₂; linarith

end QOU.Knot.FiveTwoNinthPower


