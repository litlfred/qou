import QOU.Transcendental.MathlibExt.SmoothRepresentatives.Congr

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 3 of 8: `add`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.add`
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
theorem add (h : IsRep F U) (h' : IsRep F' U') : IsRep (F + F') (fun a => U a + U' a) where
  contDiffOn := h.contDiffOn.add h'.contDiffOn
  mul_right a b hb := congrArg₂ (· + ·) (h.mul_right a b hb) (h'.mul_right a b hb)
  ae_eq := by
    filter_upwards [h.ae_eq, h'.ae_eq, Lp.coeFn_add F F'] with y h₁ h₂ h₃ a ha
    rw [h₃, Pi.add_apply, h₁ a ha, h₂ a ha]

end IsRep

end MathlibExt.SquareIntegrableForms
