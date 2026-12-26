import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.SlideInr

/-!
# DoubleCylinderHomology: `continuous_slide`

* `continuous_slide`

Archimedean step: T3 `continuous_slide`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

theorem continuous_slide : Continuous fun w : I × doubleCylinder f g =>
    slideAt f g ρ h₀ h₁ w.1 w.2 :=
  (continuous_eval (X := I) (Y := doubleCylinder f g)).comp
    (((slide f g ρ h₀ h₁).hom.continuous.comp continuous_snd).prodMk continuous_fst)

end

end TopCat.doubleCylinder
