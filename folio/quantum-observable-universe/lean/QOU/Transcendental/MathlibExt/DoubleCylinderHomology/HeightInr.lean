import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.HeightIncl

/-!
# DoubleCylinderHomology: `height_inr`

* `height_inr`

Archimedean step: T3 `height_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem height_inr (v : V) : height f g (inr f g v) = 1 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (inr_desc f g (Z := of (ULift.{u} I)) ..) v)

end TopCat.doubleCylinder
