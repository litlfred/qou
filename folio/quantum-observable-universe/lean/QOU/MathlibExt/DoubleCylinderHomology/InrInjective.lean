import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.InclInjective

/-!
# DoubleCylinderHomology: `inr_injective`

* `inr_injective`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem inr_injective : Function.Injective (inr f g) := fun y y' h => by
  have := congrArg (toEnds f g) h
  rw [toEnds_inr, toEnds_inr] at this
  exact Sum.inr.inj (Option.some.inj this)

end TopCat.doubleCylinder
