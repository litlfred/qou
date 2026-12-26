import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.SlideIncl

/-!
# DoubleCylinderHomology: `slide_inr`

* `slide_inr`

Archimedean step: T3 `slide_inr`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

theorem slide_inr (v : V) (s : I) :
    slideAt f g ρ h₀ h₁ s (inr f g v) = inr f g v :=
  DFunLike.congr_fun (F := C(I, doubleCylinder f g))
    (ConcreteCategory.congr_hom (inr_desc f g (Z := of C(I, doubleCylinder f g)) ..) v) s

end

end TopCat.doubleCylinder
