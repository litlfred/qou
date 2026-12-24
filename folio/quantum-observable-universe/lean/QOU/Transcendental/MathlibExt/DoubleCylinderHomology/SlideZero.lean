import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.HeightSlide

/-!
# DoubleCylinderHomology: `slide_zero`

* `slide_zero`

Archimedean step: T3 `slide_zero`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

theorem slide_zero (h : ∀ t, ρ (0, t) = t) (p : doubleCylinder f g) :
    slideAt f g ρ h₀ h₁ 0 p = p := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [slide_cyl, h]
  · rw [slide_incl]
  · rw [slide_inr]

end

end TopCat.doubleCylinder
