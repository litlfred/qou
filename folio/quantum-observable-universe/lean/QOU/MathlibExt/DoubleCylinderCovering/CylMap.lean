import QOU.Transcendental.MathlibExt.CoveringAction
import QOU.Transcendental.MathlibExt.DoubleCylinderHomology

/-!
# DoubleCylinderCovering: `TopCat.act`

* `TopCat.act`: an endomorphism of a space, as a function.
* `cyl_map`
* `inr_map`
* `map_cyl_apply`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

/-- An endomorphism of a space, as a function. -/
abbrev TopCat.act {X : TopCat.{u}} (e : End X) (x : X) : X := (show X ⟶ X from e) x

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

section

variable (a : X ⟶ X') (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c)

theorem cyl_map : cyl f g ≫ map a b c h h' = cylinderMap a ≫ cyl f' g' := by
  simp [cyl, map]

theorem inr_map : inr f g ≫ map a b c h h' = c ≫ inr f' g' := by
  simp [inr, map]

theorem map_cyl_apply (x : X) (t : I) : map a b c h h' (cyl f g (x, t)) = cyl f' g' (a x, t) :=
  ConcreteCategory.congr_hom (cyl_map a b c h h') (x, t)

end

end TopCat.doubleCylinder
