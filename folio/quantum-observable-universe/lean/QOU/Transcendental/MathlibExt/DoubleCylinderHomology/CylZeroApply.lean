import QOU.MathlibExt.DoubleCylinderHomology.InrDesc

/-!
# DoubleCylinderHomology: `cyl_zero_apply`

* `cyl_zero_apply`

Archimedean step: T3 `cyl_zero_apply`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem cyl_zero_apply (x : X) : cyl f g (x, 0) = incl f g (f x) :=
  ConcreteCategory.congr_hom (cyl_zero f g) x

end TopCat.doubleCylinder
