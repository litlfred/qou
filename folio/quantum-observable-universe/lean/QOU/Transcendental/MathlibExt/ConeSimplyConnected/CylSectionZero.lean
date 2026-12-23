import QOU.Transcendental.MathlibExt.ConeSimplyConnected.CylSectionComp

/-!
# ConeSimplyConnected: `cylSection_zero`

* `cylSection_zero`

Archimedean step: T3 `cylSection_zero`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

theorem cylSection_zero (x : X) :
    cylSection W (x, 0) = W (f x) ≫ eqToHom (fg_congr (cyl_zero_apply f g x).symm) := by
  rw [cylSection, mapClass_self]
  exact congrArg (W (f x) ≫ ·) (Category.comp_id _)

end TopCat.doubleCylinder
