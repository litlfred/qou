import QOU.Transcendental.MathlibExt.SquareIntegrableGrowth.TranslatePullUnit

/-!
# Forms of controlled growth on the cone are square-integrable, step 2 of 7: `fderiv_translate_pullUnit`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableGrowth`.

Archimedean step: T3 `SquareIntegrableForms.fderiv_translate_pullUnit`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares InvariantDerivative
  SmoothVectors ManifoldForms
open scoped Topology ContDiff ENNReal NNReal

section Bounds

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A] {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ}

/-- The derivatives of the components, through the pullback. -/
theorem fderiv_translate_pullUnit (η : smoothForms E (cone A) n) (v : Fin n → Herm A) (g : Aˣ)
    (x : A) : fderiv ℝ (translate η.1 v) g (g * x) =
      fderiv ℝ (translate (pullUnit g η).1 v) 1 x := by
  have h₁ := (differentiableAt_translate η v g).hasFDerivAt
  rw [← mul_one (g : A)] at h₁
  have h₂ : HasFDerivAt (fun c : A => translate η.1 v (g * c)) _ (1 : A) :=
    h₁.comp (1 : A) (ContinuousLinearMap.mul ℝ A (g : A)).hasFDerivAt
  have h₃ := h₂.congr_of_eventuallyEq (f₁ := translate (pullUnit g η).1 v) (by
    filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with c ⟨k, hk⟩
    rw [← hk]
    exact translate_pullUnit η v g k)
  rw [h₃.fderiv, mul_one]
  rfl

end Bounds

end MathlibExt.SquareIntegrableForms
