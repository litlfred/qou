import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.PiDivFourLtAngle1
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 13 of 15: `angle₁_lt_pi_div_two`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 angle₁_lt_pi_div_two
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
theorem angle₁_lt_pi_div_two : fiveTwoTet.angle₁ < π / 2 := by
  have hre := fiveTwoShape_re_pos
  have h : |fiveTwoShape.arg| < π / 2 :=
    Complex.abs_arg_lt_pi_div_two_iff.mpr (Or.inl hre)
  rw [abs_lt] at h
  simpa [fiveTwoTet, QOU.MathlibExt.IdealTetrahedron.angle₁,
    BlochWignerLobachevsky.tetAngle₁] using h.2

end QOU.Knot.FiveTwoNinthPower
