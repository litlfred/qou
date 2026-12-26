import QOU.Transcendental.MathlibExt.HarmonicRepresentative.ContinuousOrthogonalQuotient

/-!
# The harmonic part of a closed square-integrable form, step 2 of 10: `act_eq_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.act_eq_sandwich`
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

omit [FiniteDimensional ℝ A] [CompleteSpace A] [MeasurableSpace A] [BorelSpace A] in
theorem act_eq_sandwich (k : unitaryUnits A) (x : Herm A) :
    act k x = sandwich ((k : Aˣ) : A) (star ((k : Aˣ) : A)) x := by
  refine Subtype.ext (Eq.trans ?_ (coe_sandwich _ _).symm)
  rw [k.2]
  rfl

end MathlibExt.SquareIntegrableForms
