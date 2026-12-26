import QOU.Transcendental.MathlibExt.PlusFundamentalGroup.SegPointEqOfZero

/-!
# PlusFundamentalGroup: `segPoint_eq_of_one`

* `segPoint_eq_of_one`

Archimedean step: T3 `segPoint_eq_of_one`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat

theorem segPoint_eq_of_one {t : simplex.{u} 1} (h : t.down.1 1 = 0) : t = segPoint 1 := by
  have e := coord_one_dim t
  have h1 : (t.down.1 1 : ℝ) = 0 := congrArg NNReal.toReal h
  rw [h1, add_zero] at e
  rw [← segPoint_coordI t]
  exact congrArg segPoint (Subtype.ext e)

end TopCat
