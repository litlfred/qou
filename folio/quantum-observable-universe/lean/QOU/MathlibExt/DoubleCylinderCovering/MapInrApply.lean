import QOU.Transcendental.MathlibExt.DoubleCylinderCovering.MapInclApply

/-!
# DoubleCylinderCovering: `map_inr_apply`

* `map_inr_apply`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

section

variable (a : X ⟶ X') (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c)

theorem map_inr_apply (v : V) : map a b c h h' (inr f g v) = inr f' g' (c v) :=
  ConcreteCategory.congr_hom (inr_map a b c h h') v

end

end TopCat.doubleCylinder
