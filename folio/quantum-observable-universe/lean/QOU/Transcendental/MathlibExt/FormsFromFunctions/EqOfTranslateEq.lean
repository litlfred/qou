import QOU.Transcendental.MathlibExt.FormsFromFunctions.SandwichInvSandwich

/-!
# Smooth forms on the cone of Hermitian squares from equivariant functions on the group of units, step 2 of 5: `eq_of_translate_eq`

The overview is in `QOU.Transcendental.MathlibExt.FormsFromFunctions`.

Archimedean step: T3 `HermitianSquares.eq_of_translate_eq`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms ManifoldForms
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable [CompleteSpace A]

/-- **The form is determined by its translates.** -/
theorem eq_of_translate_eq {η ζ : smoothForms F (cone A) n}
    (h : ∀ (g : Aˣ) v, translate η.1 v (g : A) = translate ζ.1 v g) : η = ζ := by
  refine SmoothForms.ext fun x hx => ContinuousAlternatingMap.ext fun v => ?_
  obtain ⟨g, rfl⟩ := action_transitive x hx
  have h₁ := h g fun j => sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (v j)
  have h₂ : (fun j => sandwich (g : A) (star (g : A))
      (sandwich (↑g⁻¹ : A) (star (↑g⁻¹ : A)) (v j))) = v := funext fun j => by
    have h₃ := sandwich_inv_sandwich g⁻¹ (v j)
    rwa [inv_inv] at h₃
  rw [translate, translate, h₂] at h₁
  exact h₁

end MathlibExt.HermitianSquares
