import QOU.Transcendental.MathlibExt.SmoothRepresentatives.Eq

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 2 of 8: `congr`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.congr`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

namespace IsRep

variable {F F' : Lp E 2 ν} {U U' : A → E}

omit [FiniteDimensional ℝ A] [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] in
/-- Only the values on the units matter. -/
theorem congr (h : IsRep F U) (hU : ∀ a : Aˣ, U a = U' a) : IsRep F U' where
  contDiffOn := h.contDiffOn.congr fun x ⟨a, ha⟩ => by rw [← ha, hU]
  mul_right a b hb := by
    have h₁ := h.mul_right a b hb
    rwa [← Units.val_mul, hU, hU, Units.val_mul] at h₁
  ae_eq := by
    filter_upwards [h.ae_eq] with y hy a ha
    rw [hy a ha, hU]

end IsRep

end MathlibExt.SquareIntegrableForms
