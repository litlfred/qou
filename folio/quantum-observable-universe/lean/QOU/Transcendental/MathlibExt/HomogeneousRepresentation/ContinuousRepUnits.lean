import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.IsOpenPosMeasureOfSmulInvariant

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 16 of 19: `continuous_rep_units`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.continuous_rep_units`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function SmoothVectors
open scoped ENNReal ContDiff Topology

variable {A Y E : Type*} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A]
variable [CompleteSpace A] [MeasurableSpace A] [BorelSpace A]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [R1Space Y] [MulAction Aˣ Y] [ContinuousSMul Aˣ Y] [MeasurableSMul Aˣ Y] {ν : Measure Y}
variable [IsFiniteMeasure ν] [ν.InnerRegularCompactLTTop]
variable [SMulInvariantMeasure Aˣ Y ν] [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (p ≠ ⊤)] {l : Measure Aˣ} [l.IsMulLeftInvariant]
variable [IsFiniteMeasureOnCompacts l] {y₀ : Y} {f : A → ℝ} {K : Set A}

omit [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [SecondCountableTopology Y] [CompleteSpace E] in
/-- The representation on `Lᵖ(Y)` satisfies the continuity condition for smoothing. -/
theorem continuous_rep_units (F : Lp E p ν) : Continuous fun g => rep Aˣ E ν p g F := by
  exact continuous_rep F

end MathlibExt.HomogeneousRepresentation
