import QOU.Transcendental.MathlibExt.ConeSimplyConnected.CylSectionZero

/-!
# ConeSimplyConnected: `endSection_eq`

* `endSection`: the choice of paths at the end of the cylinder.
* `endSection_eq`

Archimedean step: T3 `endSection_eq`
-/

open CategoryTheory CategoryTheory.Limits Opposite Simplicial Topology unitInterval

universe u

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

variable {f g} {b : FundamentalGroupoid (doubleCylinder f g)} (W : ∀ y : Y, b ⟶ ⟨incl f g y⟩)

variable (hW : ∀ (y y' : Y) (γ : Path y y'), W y ≫ pathClass (γ.map (incl f g).hom.continuous) = W y')

/-- The choice of paths at the end of the cylinder. -/
noncomputable def endSection (x : X) : b ⟶ ⟨inr f g (g x)⟩ :=
  cylSection W (x, 1) ≫ eqToHom (fg_congr (cyl_one_apply f g x))

include hW in
theorem endSection_eq {x x' : X} (δ : Path x x') (h : g x = g x')
    (hδ : ∀ t, g (δ t) = g x) :
    endSection (g := g) W x ≫ eqToHom (fg_congr (congrArg (inr f g) h)) = endSection W x' := by
  have e := cylSection_comp (g := g) W hW (δ.prod (Path.refl 1))
  rw [pathClass_congr (γ' := Path.refl (inr f g (g x)))
    (fun t => (cyl_one_apply f g _).trans (congrArg (inr f g) (hδ t))) (cyl_one_apply f g x)
    ((cyl_one_apply f g x').trans (congrArg (inr f g) h.symm)), pathClass_refl] at e
  rw [endSection, endSection, ← e]
  simp

end TopCat.doubleCylinder
