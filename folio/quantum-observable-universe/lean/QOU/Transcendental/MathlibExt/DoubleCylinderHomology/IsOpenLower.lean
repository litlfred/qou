import QOU.MathlibExt.DoubleCylinderHomology.UpOneLeft

/-!
# DoubleCylinderHomology: `isOpen_lower`

* `isOpen_lower`

Archimedean step: T3 `isOpen_lower`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

theorem isOpen_lower : IsOpen (lower f g) :=
  isOpen_lt (continuous_subtype_val.comp (height f g).continuous) continuous_const

end TopCat.doubleCylinder
