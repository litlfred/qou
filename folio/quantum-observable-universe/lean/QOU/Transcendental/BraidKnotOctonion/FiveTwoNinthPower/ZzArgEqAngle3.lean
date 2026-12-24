import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.TwoPiDivNineLtZzArg
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 8 of 15: `zz_arg_eq_angle₃`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zz_arg_eq_angle₃
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

/-- `arg z` is the third dihedral angle. -/
theorem zz_arg_eq_angle₃ : zz.arg = fiveTwoTet.angle₃ := by
  simp [zz, fiveTwoTet, QOU.MathlibExt.IdealTetrahedron.angle₃,
    BlochWignerLobachevsky.tetAngle₃, one_div]

end QOU.Knot.FiveTwoNinthPower
