import QOU.MathlibExt.DoubleCylinderHomology.CylDesc

/-!
# DoubleCylinderHomology: `incl_desc`

* `incl_desc`

Archimedean step: T3 `incl_desc`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : V ⟶ Z)
  (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = g ≫ c)

theorem incl_desc : incl f g ≫ desc f g a b c h₀ h₁ = b :=
  (Category.assoc _ _ _).trans <|
    (congrArg (coprod.inl ≫ ·) (pushout.inr_desc _ _ _)).trans (coprod.inl_desc _ _)

end

end TopCat.doubleCylinder
