import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.Tactic.CategoryTheory.Monoidal.Basic

/-!
# Stage `T0`: closed diagrams are frame-coinvariant

`closed_frame_coinvariant`: in a monoidal category `C`, let `A` be an object with a morphism
`η : 𝟙 ⟶ A` and let `δ : 𝟭 C ⟶ A ⊗ -` be a frame coaction that is natural for **all** morphisms of
`C` and is the unit coaction on the monoidal unit, `δ_𝟙 = λ⁻¹ ≫ (η ▷ 𝟙)`. Then for every closure
`f : X ⟶ 𝟙`,

  `δ_X ≫ (A ◁ f) = λ_X⁻¹ ≫ (η ⊗ f)`,

so the frame sees a closed diagram only through the unit of `A`.

The proof is one naturality square, `δ_X ≫ (A ◁ f) = f ≫ δ_𝟙`, followed by the unit hypothesis and
monoidal coherence. No Hopf structure, Haar integral, ground ring or `classical` is used.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0FrameCoinvariance

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- **Closed diagrams are frame-coinvariant.** A coaction `δ : 𝟭 C ⟶ A ⊗ -`, natural for every
morphism and equal to the unit coaction on `𝟙`, restricts along any closure `f : X ⟶ 𝟙` to
`η ⊗ f`. -/
theorem closed_frame_coinvariant (A : C) (η : 𝟙_ C ⟶ A) (δ : 𝟭 C ⟶ tensorLeft A)
    (hδ : δ.app (𝟙_ C) = (λ_ (𝟙_ C)).inv ≫ (η ▷ 𝟙_ C)) {X : C} (f : X ⟶ 𝟙_ C) :
    δ.app X ≫ (A ◁ f) = (λ_ X).inv ≫ (η ⊗ₘ f) := by
  have hnat : δ.app X ≫ (A ◁ f) = f ≫ δ.app (𝟙_ C) := (δ.naturality f).symm
  rw [hnat, hδ, tensorHom_def', leftUnitor_inv_naturality_assoc]

end QOU.PreTranscription.T0FrameCoinvariance
