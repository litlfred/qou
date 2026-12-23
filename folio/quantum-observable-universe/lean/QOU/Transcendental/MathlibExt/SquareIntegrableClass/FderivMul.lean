import QOU.Transcendental.MathlibExt.SquareIntegrableClass.IsRepFormD

/-!
# The class of a square-integrable form on the cone, and integration by parts, step 7 of 11: `fderiv_mul`

The overview is in `QOU.Transcendental.MathlibExt.SquareIntegrableClass`.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.fderiv_mul`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms ManifoldForms HermitianSquares SmoothVectors
    HomogeneousRepresentation
  LieCohomology
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ}

variable (Λ ν) in
/-- A smooth form on the cone that is invariant under `Λ` and whose components and their first
derivatives along the group are square-integrable. -/
structure IsSquareIntegrable (η : smoothForms E (cone A) n) : Prop where
  invariant : ∀ b ∈ Λ, ∀ (g : Aˣ) v, translate η.1 v (b * g) = translate η.1 v g
  memLp : ∀ v, MemLp (ofInverse Λ (translate η.1 v)) 2 ν
  memLp_fderiv : ∀ v (x : Herm A),
    MemLp (ofInverse Λ fun g => fderiv ℝ (translate η.1 v) g (g * x)) 2 ν

namespace IsSquareIntegrable

variable {η : smoothForms E (cone A) n} (h : IsSquareIntegrable Λ ν η)
include h

omit [FiniteDimensional ℝ A] [MeasurableSpace A] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)]
  [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] in
theorem fderiv_mul (v : Fin n → Herm A) (x : A) (b : Aˣ) (hb : b ∈ Λ) (g : Aˣ) :
    fderiv ℝ (translate η.1 v) (b * g) (b * g * x) = fderiv ℝ (translate η.1 v) g (g * x) := by
  have h₁ := (differentiableAt_translate η v (b * g)).hasFDerivAt
  rw [Units.val_mul] at h₁
  have h₂ : HasFDerivAt (fun c : A => translate η.1 v (b * c)) _ (g : A) :=
    h₁.comp (g : A) (ContinuousLinearMap.mul ℝ A (b : A)).hasFDerivAt
  have h₃ := h₂.congr_of_eventuallyEq (f₁ := translate η.1 v) (by
    filter_upwards [(isOpen_isUnit A).mem_nhds g.isUnit] with c ⟨k, hk⟩
    rw [← hk]
    exact (h.invariant b hb k v).symm)
  rw [h₃.fderiv, mul_assoc]
  rfl

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
