import QOU.MathlibExt.DoubleCylinderHomology.ToEndsInr

/-!
# DoubleCylinderHomology: `incl_injective`

* `incl_injective`

Archimedean step: T3 `incl_injective`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem incl_injective : Function.Injective (incl f g) := fun y y' h => by
  have := congrArg (toEnds f g) h
  rw [toEnds_incl, toEnds_incl] at this
  exact Sum.inl.inj (Option.some.inj this)

end TopCat.doubleCylinder
