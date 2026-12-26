import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DownZeroRight

/-!
# DoubleCylinderHomology: `down_one_right`

* `down_one_right`

Archimedean step: T3 `down_one_right`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem down_one_right (s : I) : down (s, 1) = 1 := clamp_of_ge (by simp)

end TopCat.doubleCylinder
