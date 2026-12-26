import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.IsOpenLower

/-!
# DoubleCylinderHomology: `isOpen_upper`

* `isOpen_upper`

Archimedean step: T3 `isOpen_upper`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isOpen_upper : IsOpen (upper f g) :=
  isOpen_lt continuous_const (continuous_subtype_val.comp (height f g).continuous)

end TopCat.doubleCylinder
