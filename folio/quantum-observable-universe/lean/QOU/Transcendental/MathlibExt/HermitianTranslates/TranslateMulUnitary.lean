import QOU.Transcendental.MathlibExt.HermitianTranslates.TranslateMul

/-!
# Forms on the cone of Hermitian squares as functions on the group of units, step 2 of 7: `translate_mul_unitary`

The overview is in `QOU.Transcendental.MathlibExt.HermitianTranslates`.

Archimedean step: T3 `HermitianSquares.translate_mul_unitary`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

/-- For an element of the unitary group, right translation acts on the tuple. -/
theorem translate_mul_unitary (η : Herm A → Herm A [⋀^Fin n]→L[ℝ] F) (v : Fin n → Herm A) (g : A)
    {k : A} (hk : k * star k = 1) :
    translate η v (g * k) = translate η (fun j => sandwich k (star k) (v j)) g := by
  have h : sandwich k (star k) (1 : Herm A) = 1 := Subtype.ext ((sandwich_one k).trans hk)
  rw [translate_mul, h]
  rfl

end MathlibExt.HermitianSquares
