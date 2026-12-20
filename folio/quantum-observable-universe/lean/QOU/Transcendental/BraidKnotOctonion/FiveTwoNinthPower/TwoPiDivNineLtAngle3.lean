import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.ZzArgEqAngle3
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 9 of 15: `two_pi_div_nine_lt_angle₃`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_pi_div_nine_lt_angle₃
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

/-- **The 5₂ tetrahedron's third dihedral angle exceeds `2π/9`.**

`qou-52ch`'s chord bound needs this of the *smallest* angle; `angle₃` is the
smallest numerically (`0.7039` against `1.0300` and `1.4077`), but that ordering
is not proved here — see the module header. -/
theorem two_pi_div_nine_lt_angle₃ : 2 * Real.pi / 9 < fiveTwoTet.angle₃ := by
  rw [← zz_arg_eq_angle₃]; exact two_pi_div_nine_lt_zz_arg

/-! ## §9 — The other two angles, and hence the minimum

The chord bound wants the SMALLEST angle to exceed `2π/9`.  §8 gives that for
`angle₃`; the other two clear it with room, and by a cheaper route — both exceed
`π/4`, and `π/4 > 2π/9` because `1/4 > 2/9`.  So no ordering of the three needs
proving. -/

end QOU.Knot.FiveTwoNinthPower
