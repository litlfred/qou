import QOU.Transcendental.MathlibExt.SquareIntegrableClass

/-!
# An invariant form with a square-integrable primitive is zero, step 1 of 3: `rep_const`

The overview is in `QOU.Transcendental.MathlibExt.ExactInvariantForm`.

Archimedean step: T3 `SquareIntegrableForms.IsSquareIntegrable.rep_const`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [StarRing A] [StarModule ℝ A] [ContinuousStar A] {n : ℕ} [CompleteSpace E]

namespace IsSquareIntegrable

omit [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A] [BorelSpace A]
  [BorelSpace (Aˣ ⧸ Λ)] [StarRing A] [StarModule ℝ A] [ContinuousStar A] [CompleteSpace E] in
theorem rep_const (w : E) (g : Aˣ) : rep Aˣ E ν 2 g (Lp.const 2 ν w) = Lp.const 2 ν w :=
  DomMulAct.smul_Lp_const _ _

end IsSquareIntegrable

end MathlibExt.SquareIntegrableForms
