import QOU.Transcendental.MathlibExt.SmoothRepresentatives.Smul

/-!
# Alternating forms with square-integrable values that have smooth representatives, step 5 of 8: `sum`

The overview is in `QOU.Transcendental.MathlibExt.SmoothRepresentatives`.

Archimedean step: T3 `SquareIntegrableForms.IsRep.sum`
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
theorem sum {ι : Type*} (s : Finset ι) {F : ι → Lp E 2 ν} {U : ι → A → E}
    (h : ∀ i, IsRep (F i) (U i)) : IsRep (∑ i ∈ s, F i) (fun a => ∑ i ∈ s, U i a) := by
  induction s using Finset.cons_induction with
  | empty =>
    simp only [Finset.sum_empty]
    refine ⟨contDiffOn_const, fun _ _ _ => rfl, ?_⟩
    filter_upwards [Lp.coeFn_zero E 2 ν] with y h₁ a _
    rw [h₁]
    rfl
  | cons i s hi ih =>
    simp only [Finset.sum_cons]
    exact (h i).add ih

end IsRep

end MathlibExt.SquareIntegrableForms
