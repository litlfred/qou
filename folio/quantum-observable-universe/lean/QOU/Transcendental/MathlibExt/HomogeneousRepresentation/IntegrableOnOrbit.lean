import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.ExistsLintegralOrbitLe

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 5 of 19: `integrableOn_orbit`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.integrableOn_orbit`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set
open scoped ENNReal Topology Pointwise

variable {G Y : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
variable [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]
variable [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] [SecondCountableTopology Y]
variable [MulAction G Y] [ContinuousSMul G Y] {ν : Measure Y} [SMulInvariantMeasure G Y ν]
variable {l : Measure G} [l.IsMulLeftInvariant]

/-- **The pull-back of an integrable function to the group is integrable on compact sets.** -/
theorem integrableOn_orbit [IsFiniteMeasure ν] [IsFiniteMeasureOnCompacts l] [SFinite l]
    [LocallyCompactSpace G] [T2Space G] {E : Type*} [NormedAddCommGroup E]
    {y₀ : Y} (hy : ∀ U ∈ 𝓝 (1 : G), ν ((· • y₀) '' U) ≠ 0) {K : Set G} (hK : IsCompact K)
    {F : Y → E} (hF : StronglyMeasurable F) (hFi : Integrable F ν) :
    IntegrableOn (fun h => F (h⁻¹ • y₀)) K l := by
  obtain ⟨C, hC, h⟩ := exists_lintegral_orbit_le (l := l) hy hK
  refine ⟨(hF.comp_measurable
    (continuous_inv.smul continuous_const).measurable).aestronglyMeasurable, ?_⟩
  exact (h _ hF.enorm).trans_lt (ENNReal.mul_lt_top hC.lt_top hFi.2)

end MathlibExt.HomogeneousRepresentation
