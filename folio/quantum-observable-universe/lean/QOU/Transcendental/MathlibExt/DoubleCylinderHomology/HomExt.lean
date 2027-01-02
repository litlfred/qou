import QOU.MathlibExt.DoubleCylinderHomology.CylOne

/-!
# DoubleCylinderHomology: `hom_ext`

* `hom_ext`

Archimedean step: T3 `hom_ext`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} in
theorem hom_ext {Z : TopCat.{u}} {a b : doubleCylinder f g ⟶ Z} (h₁ : cyl f g ≫ a = cyl f g ≫ b)
    (h₂ : incl f g ≫ a = incl f g ≫ b) (h₃ : inr f g ≫ a = inr f g ≫ b) : a = b := by
  refine pushout.hom_ext h₁ (coprod.hom_ext ?_ ?_)
  · exact (Category.assoc _ _ _).symm.trans (h₂.trans (Category.assoc _ _ _))
  · exact (Category.assoc _ _ _).symm.trans (h₃.trans (Category.assoc _ _ _))

end TopCat.doubleCylinder
