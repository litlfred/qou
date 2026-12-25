import QOU.Transcendental.MathlibExt.DoubleCylinderHomology.ContinuousSlide

/-!
# DoubleCylinderHomology: `height_slide`

* `height_slide`

Archimedean step: T3 `height_slide`
-/

open CategoryTheory CategoryTheory.Limits Opposite Topology unitInterval

universe u

open ChainComplex

namespace TopCat.doubleCylinder

variable {X Y V : TopCat.{u}} (f : X ⟶ Y) (g : X ⟶ V)

section

variable (ρ : C(I × I, I)) (h₀ : ∀ s, ρ (s, 0) = 0) (h₁ : ∀ s, ρ (s, 1) = 1)

theorem height_slide (p : doubleCylinder f g) (s : I) :
    height f g (slideAt f g ρ h₀ h₁ s p) = ρ (s, height f g p) := by
  rcases exists_point f g p with ⟨⟨x, t⟩, rfl⟩ | ⟨y, rfl⟩ | ⟨v, rfl⟩
  · rw [slide_cyl, height_cyl, height_cyl]
  · rw [slide_incl, height_incl, h₀]
  · rw [slide_inr, height_inr, h₁]

end

end TopCat.doubleCylinder
