import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.ContinuousRep

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 3 of 19: `continuous_orthogonal_rep`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.continuous_orthogonal_rep`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory DomMulAct
open scoped ENNReal InnerProductSpace

variable {G Y E : Type*} [Group G] [MeasurableSpace Y] [MulAction G Y] {ν : Measure Y}
variable [SMulInvariantMeasure G Y ν] [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- **The representation on `L²(Y)` is strongly continuous and orthogonal.** -/
theorem continuous_orthogonal_rep [TopologicalSpace G] [MeasurableSpace G] [OpensMeasurableSpace G]
    [ContinuousInv G] [TopologicalSpace Y] [R1Space Y] [BorelSpace Y] [ContinuousSMul G Y]
    [IsLocallyFiniteMeasure ν] [ν.InnerRegularCompactLTTop] :
    (∀ F : Lp E 2 ν, Continuous fun g => rep G E ν 2 g F) ∧
      ∀ (g : G) (F F' : Lp E 2 ν), ⟪rep G E ν 2 g F, rep G E ν 2 g F'⟫_ℝ = ⟪F, F'⟫_ℝ := by
  have : Fact ((2 : ℝ≥0∞) ≠ ∞) := ⟨ENNReal.ofNat_ne_top⟩
  exact ⟨continuous_rep, fun g F F' =>
    (LinearMap.norm_map_iff_inner_map_map (rep G E ν 2 g)).mp (norm_rep g) F F'⟩

end MathlibExt.HomogeneousRepresentation
