import QOU.Transcendental.MathlibExt.HarmonicRepresentative.ExistsFormOfSmoothedExact

/-!
# The harmonic part of a closed square-integrable form, step 6 of 10: `translate_sub_sub`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.translate_sub_sub`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory Filter SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
  LieCohomology EquivariantForms EquivariantDecomposition CasimirDecomposition StarDecomposition
  PositiveTrace
open scoped Topology ContDiff ENNReal NNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]
  {l : Measure Aˣ} [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [IsFiniteMeasureOnCompacts l]
  {β : Type*} [Fintype β] {b : Module.Basis β ℝ (selfAdjoint.submodule ℝ A)}

omit [FiniteDimensional ℝ A] [CompleteSpace E] [MeasurableSpace A] [BorelSpace A] in
theorem translate_sub_sub (φ₁ φ₂ φ₃ : smoothForms E (cone A) n) (v : Fin n → Herm A) (g : A) :
    translate (φ₁ - (φ₂ - φ₃)).1 v g =
      translate φ₁.1 v g + (-1 : ℝ) • translate φ₂.1 v g + translate φ₃.1 v g := by
  have h : translate (φ₁ - (φ₂ - φ₃)).1 v g =
      translate φ₁.1 v g - (translate φ₂.1 v g - translate φ₃.1 v g) := rfl
  rw [h, neg_one_smul]
  abel

end MathlibExt.SquareIntegrableForms
