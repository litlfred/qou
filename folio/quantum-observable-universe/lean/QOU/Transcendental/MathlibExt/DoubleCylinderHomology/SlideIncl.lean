import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.SlideCyl

/-!
# DoubleCylinderHomology: `slide_incl`

* `slide_incl`

Archimedean step: T3 `slide_incl`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

theorem slide_incl (y : Y) (s : I) :
    slideAt f g ρ h₀ h₁ s (incl f g y) = incl f g y :=
  DFunLike.congr_fun (F := C(I, doubleCylinder f g))
    (ConcreteCategory.congr_hom (incl_desc f g (Z := of C(I, doubleCylinder f g)) ..) y) s

end

end TopCat.doubleCylinder
