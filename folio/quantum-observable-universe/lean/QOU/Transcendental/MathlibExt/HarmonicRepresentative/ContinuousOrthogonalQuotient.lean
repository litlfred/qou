import QOU.Transcendental.MathlibExt.PlacesDecomposition
import QOU.Transcendental.MathlibExt.FixedVectors
import QOU.Transcendental.MathlibExt.SquareIntegrableBound

/-!
# The harmonic part of a closed square-integrable form, step 1 of 10: `continuous_orthogonal_quotient`

The overview is in `QOU.Transcendental.MathlibExt.HarmonicRepresentative`.

Archimedean step: T3 `SquareIntegrableForms.continuous_orthogonal_quotient`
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

/-- The representation on `L²(Aˣ/Λ)` is strongly continuous and orthogonal. -/
theorem continuous_orthogonal_quotient :
    (∀ F : Lp E 2 ν, Continuous fun g => rep Aˣ E ν 2 g F) ∧
      ∀ (g : Aˣ) (F F' : Lp E 2 ν), ⟪rep Aˣ E ν 2 g F, rep Aˣ E ν 2 g F'⟫_ℝ = ⟪F, F'⟫_ℝ := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have : SecondCountableTopology Aˣ :=
    (Units.isOpenEmbedding_val (R := A)).isEmbedding.secondCountableTopology
  have := HomogeneousRegular.regularSpace_quotient Λ
  exact continuous_orthogonal_rep

end MathlibExt.SquareIntegrableForms
