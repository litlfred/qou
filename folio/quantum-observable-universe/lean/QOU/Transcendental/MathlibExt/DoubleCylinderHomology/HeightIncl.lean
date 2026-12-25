import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.HeightCyl

/-!
# DoubleCylinderHomology: `height_incl`

* `height_incl`

Archimedean step: T3 `height_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem height_incl (y : Y) : height f g (incl f g y) = 0 :=
  congrArg ULift.down (ConcreteCategory.congr_hom (incl_desc f g (Z := of (ULift.{u} I)) ..) y)

end TopCat.doubleCylinder
