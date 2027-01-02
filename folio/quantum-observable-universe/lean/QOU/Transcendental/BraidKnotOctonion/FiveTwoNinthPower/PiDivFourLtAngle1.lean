import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.FiveTwoShapeImGtRe
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 12 of 15: `pi_div_four_lt_angle₁`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pi_div_four_lt_angle₁
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- **`π/4 < angle₁`**, from `Im y₁ > Re y₁`. -/
theorem pi_div_four_lt_angle₁ : π / 4 < fiveTwoTet.angle₁ := by
  have hre := fiveTwoShape_re_pos
  have h : |fiveTwoShape.arg| < π / 2 :=
    Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre)
  rw [abs_lt] at h
  have harg : fiveTwoShape.arg = Real.arctan (fiveTwoShape.im / fiveTwoShape.re) := by
    rw [← Complex.tan_arg, Real.arctan_tan h.1 h.2]
  have hgt : (1:ℝ) < fiveTwoShape.im / fiveTwoShape.re :=
    (one_lt_div hre).mpr fiveTwoShape_im_gt_re
  have : π / 4 < fiveTwoShape.arg := by
    rw [harg, ← Real.arctan_one]; exact Real.arctan_strictMono hgt
  simpa [fiveTwoTet, QOU.MathlibExt.IdealTetrahedron.angle₁,
    BlochWignerLobachevsky.tetAngle₁] using this

end QOU.Knot.FiveTwoNinthPower
