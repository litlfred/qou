import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.InclDesc

/-!
# DoubleCylinderHomology: `inr_desc`

* `inr_desc`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : V ⟶ Z)
  (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = g ≫ c)

theorem inr_desc : inr f g ≫ desc f g a b c h₀ h₁ = c :=
  (Category.assoc _ _ _).trans <|
    (congrArg (coprod.inr ≫ ·) (pushout.inr_desc _ _ _)).trans (coprod.inr_desc _ _)

end

end TopCat.doubleCylinder
