import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.NormRep

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 2 of 19: `continuous_rep`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.continuous_rep`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory DomMulAct
open scoped ENNReal InnerProductSpace

variable {G Y E : Type*} [Group G] [MeasurableSpace Y] [MulAction G Y] {ν : Measure Y}
variable [SMulInvariantMeasure G Y ν] [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- The representation is strongly continuous. -/
theorem continuous_rep [TopologicalSpace G] [MeasurableSpace G] [OpensMeasurableSpace G]
    [ContinuousInv G] [TopologicalSpace Y] [R1Space Y] [BorelSpace Y] [ContinuousSMul G Y]
    [IsLocallyFiniteMeasure ν] [ν.InnerRegularCompactLTTop] [Fact (p ≠ ∞)] (F : Lp E p ν) : Continuous fun g => rep G E ν p g F :=
  (continuous_mk.comp continuous_inv).smul continuous_const

end MathlibExt.HomogeneousRepresentation
