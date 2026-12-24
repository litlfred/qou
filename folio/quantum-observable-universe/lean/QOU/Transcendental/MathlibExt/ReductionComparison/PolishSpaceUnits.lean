import QOU.Transcendental.MathlibExt.ExactFormGrowth
import QOU.Transcendental.MathlibExt.QuotientMeasure
import QOU.Transcendental.MathlibExt.ScaledGroup

/-!
# The comparison theorem for a group with a set of representatives of controlled growth, step 1 of 5: `polishSpace_units`

The overview is in `QOU.Transcendental.MathlibExt.ReductionComparison`.

Archimedean step: T3 `SquareIntegrableForms.polishSpace_units`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothForms HermitianSquares HomogeneousFunction TopologicalSpace
open scoped Topology ContDiff ENNReal

/-- The units of a finite-dimensional algebra are a Polish space. -/
theorem polishSpace_units {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
    [CompleteSpace A] : PolishSpace Aˣ := by
  have : ProperSpace A := FiniteDimensional.proper_real A
  have h := Units.isOpenEmbedding_val (R := A)
  have := h.isOpen_range.polishSpace
  exact h.isEmbedding.toHomeomorph.isClosedEmbedding.polishSpace

end MathlibExt.SquareIntegrableForms
