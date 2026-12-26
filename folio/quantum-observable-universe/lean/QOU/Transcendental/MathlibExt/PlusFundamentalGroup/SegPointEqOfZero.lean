import MathlibExt.HigherKGroup
import MathlibExt.NerveProduct
import QOU.Transcendental.MathlibExt.CoveringDeck
import QOU.Transcendental.MathlibExt.PlusCovering
import QOU.Transcendental.MathlibExt.SingularPi

/-!
# PlusFundamentalGroup: `segPoint_eq_of_zero`

* `segPoint_eq_of_zero`

Archimedean step: T3 `segPoint_eq_of_zero`
-/

open CategoryTheory Opposite Simplicial SSet Topology

universe u

namespace TopCat

theorem segPoint_eq_of_zero {t : simplex.{u} 1} (h : t.down.1 0 = 0) : t = segPoint 0 := by
  rw [← segPoint_coordI t]
  exact congrArg segPoint (Subtype.ext (congrArg NNReal.toReal h))

end TopCat
