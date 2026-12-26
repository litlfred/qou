import QOU.MathlibExt.DoubleCylinderHomology.InrInjective

/-!
# DoubleCylinderHomology: `incl_ne_inr`

* `incl_ne_inr`

Archimedean step: T3 `incl_ne_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem incl_ne_inr (y : Y) (v : V) : incl f g y ≠ inr f g v := fun h => by
  have := congrArg (toEnds f g) h
  rw [toEnds_incl, toEnds_inr] at this
  exact Sum.inl_ne_inr (Option.some.inj this)

end TopCat.doubleCylinder
