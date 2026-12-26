import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DownOneRight

/-!
# DoubleCylinderHomology: `down_zero_left`

* `down_zero_left`

Archimedean step: T3 `down_zero_left`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem down_zero_left (t : I) : down (0, t) = t := by rw [down_apply]; simp [clamp_coe]

end TopCat.doubleCylinder
