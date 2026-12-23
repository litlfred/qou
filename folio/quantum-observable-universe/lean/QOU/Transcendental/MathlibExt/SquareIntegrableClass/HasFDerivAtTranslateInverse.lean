import QOU.Transcendental.MathlibExt.SquareIntegrableClass.DifferentiableAtTranslate

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 3 of 11: `hasFDerivAt_translate_inverse`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.hasFDerivAt_translate_inverse`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

section Translates

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The derivative of a component as a function of the inverse. -/
theorem hasFDerivAt_translate_inverse (η : smoothForms E (cone A) n) (v : Fin n → Herm A) (a : Aˣ)
    (x : A) : -fderiv ℝ (fun b => translate η.1 v (Ring.inverse b)) a (x * a) =
      fderiv ℝ (translate η.1 v) ↑a⁻¹ (↑a⁻¹ * x) := by
  have h₁ := (differentiableAt_translate η v a⁻¹).hasFDerivAt
  rw [← Ring.inverse_unit a] at h₁
  have h₂ : HasFDerivAt (fun b => translate η.1 v (Ring.inverse b)) _ (a : A) :=
    h₁.comp (a : A) (hasFDerivAt_ringInverse a)
  rw [h₂.fderiv, Ring.inverse_unit]
  simp [mul_assoc]

end Translates

end MathlibExt.SquareIntegrableForms
