import QOU.MathlibExt.DoubleCylinderCovering.CylMap

/-!
# DoubleCylinderCovering: `map_incl_apply`

* `map_incl_apply`

Archimedean step: T3 `map_incl_apply`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

section

variable (a : X ⟶ X') (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c)

theorem map_incl_apply (y : Y) : map a b c h h' (incl f g y) = incl f' g' (b y) :=
  ConcreteCategory.congr_hom (incl_map a b c h h') y

end

end TopCat.doubleCylinder
