import QOU.Transcendental.MathlibExt.SmoothRepresentatives.Add

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 4 of 8: `smul`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.smul`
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
theorem smul (c : ℝ) (h : IsRep F U) : IsRep (c • F) (fun a => c • U a) where
  contDiffOn := h.contDiffOn.const_smul c
  mul_right a b hb := congrArg (c • ·) (h.mul_right a b hb)
  ae_eq := by
    filter_upwards [h.ae_eq, Lp.coeFn_smul c F] with y h₁ h₃ a ha
    rw [h₃, Pi.smul_apply, h₁ a ha]

end IsRep

end MathlibExt.SquareIntegrableForms
