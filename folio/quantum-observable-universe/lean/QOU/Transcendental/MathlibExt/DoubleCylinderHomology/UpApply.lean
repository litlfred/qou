import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.DownApply

/-!
# DoubleCylinderHomology: `up_apply`

* `up_apply`

Archimedean step: T3 `up_apply`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem up_apply (s t : I) : up (s, t) = clamp ((1 + 2 * (s : ℝ)) * t) := rfl

end TopCat.doubleCylinder
