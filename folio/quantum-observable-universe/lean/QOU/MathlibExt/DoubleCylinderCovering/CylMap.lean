import QOU.Transcendental.MathlibExt.CoveringAction
import QOU.Transcendental.MathlibExt.DoubleCylinderHomology

/-!
# DoubleCylinderCovering: `TopCat.act`

* `TopCat.act`: an endomorphism of a space, as a function.
* `map_congr`
* `cyl_map`
* `inr_map`
* `map_cyl_apply`
-/

open CategoryTheory CategoryTheory.Limits Topology unitInterval

universe u v

/-- An endomorphism of a space, as a function. -/
abbrev TopCat.act {X : TopCat.{u}} (e : End X) (x : X) : X := e.asHom x

namespace TopCat.doubleCylinder

variable {X Y V X' Y' V' : TopCat.{u}} {f : X ⟶ Y} {g : X ⟶ V} {f' : X' ⟶ Y'} {g' : X' ⟶ V'}

/-- The map of double mapping cylinders depends only on its three components. -/
theorem map_congr {a a' : X ⟶ X'} {b b' : Y ⟶ Y'} {c c' : V ⟶ V'} (ha : a = a') (hb : b = b')
    (hc : c = c') {h : a ≫ f' = f ≫ b} {h' : a ≫ g' = g ≫ c} {k : a' ≫ f' = f ≫ b'}
    {k' : a' ≫ g' = g ≫ c'} : map a b c h h' = map a' b' c' k k' := by
  subst ha hb hc
  rfl

section

variable (a : X ⟶ X') (b : Y ⟶ Y') (c : V ⟶ V') (h : a ≫ f' = f ≫ b) (h' : a ≫ g' = g ≫ c)

theorem cyl_map : cyl f g ≫ map a b c h h' = cylinderMap a ≫ cyl f' g' :=
  pushout.inl_desc _ _ _

theorem inr_map : inr f g ≫ map a b c h h' = c ≫ inr f' g' :=
  (Category.assoc _ _ _).trans <|
    (congrArg (coprod.inr ≫ ·) (pushout.inr_desc _ _ _)).trans <|
      (Category.assoc _ _ _).symm.trans <|
        (congrArg (· ≫ pushout.inr _ _) (coprod.inr_map _ _)).trans (Category.assoc _ _ _)

theorem map_cyl_apply (x : X) (t : I) : map a b c h h' (cyl f g (x, t)) = cyl f' g' (a x, t) :=
  ConcreteCategory.congr_hom (cyl_map a b c h h') (x, t)

end

end TopCat.doubleCylinder
