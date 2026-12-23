import QOU.Transcendental.MathlibExt.HarmonicRepresentative.TranslateSubSub

/-!
# The harmonic part of a closed square-integrable form, step 7 of 10: `isRep_sub_sub`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.isRep_sub_sub`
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

omit [FiniteDimensional ℝ A] [CompleteSpace E] [BorelSpace A] [BorelSpace (Aˣ ⧸ Λ)]
  [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] [IsFiniteMeasure ν] [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν]
  [MeasurableSpace A] in
theorem isRep_sub_sub {φ₁ φ₂ φ₃ : smoothForms E (cone A) n} {v : Fin n → Herm A}
    {F F₁ F₂ F₃ : Lp E 2 ν} (h₁ : IsRep F₁ fun a => translate φ₁.1 v (Ring.inverse a))
    (h₂ : IsRep F₂ fun a => translate φ₂.1 v (Ring.inverse a))
    (h₃ : IsRep F₃ fun a => translate φ₃.1 v (Ring.inverse a)) (hF : F = F₁ + (-1 : ℝ) • F₂ + F₃) :
    IsRep F fun a => translate (φ₁ - (φ₂ - φ₃)).1 v (Ring.inverse a) := by
  rw [hF]
  exact ((h₁.add (h₂.smul (-1))).add h₃).congr fun a => (translate_sub_sub _ _ _ _ _).symm

end MathlibExt.SquareIntegrableForms
