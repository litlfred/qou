import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.UpApply

/-!
# DoubleCylinderHomology: `mid_apply`

* `mid_apply`

Archimedean step: T3 `mid_apply`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem mid_apply (s t : I) : mid (s, t) = clamp ((1 - (s : ℝ)) * t +
    s * (min (3 * (t : ℝ)) (1 / 2) + max 0 (3 * (t : ℝ) - 5 / 2))) := rfl

end TopCat.doubleCylinder
