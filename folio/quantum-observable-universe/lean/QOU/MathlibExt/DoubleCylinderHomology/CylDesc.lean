import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.HomExt

/-!
# DoubleCylinderHomology: `desc`

* `desc`: a map out of the mapping cone.
* `cyl_desc`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

/-- A map out of the mapping cone. -/
noncomputable def desc {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : V ⟶ Z)
    (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = g ≫ c) :
    doubleCylinder f g ⟶ Z :=
  pushout.desc a (coprod.desc b c) (by
    apply coprod.hom_ext
    · simpa using h₀
    · simpa using h₁)

section

variable {Z : TopCat.{u}} (a : cylinder X ⟶ Z) (b : Y ⟶ Z) (c : V ⟶ Z)
  (h₀ : cylinderEnd X 0 ≫ a = f ≫ b) (h₁ : cylinderEnd X 1 ≫ a = g ≫ c)

theorem cyl_desc : cyl f g ≫ desc f g a b c h₀ h₁ = a := pushout.inl_desc _ _ _

end

end TopCat.doubleCylinder
