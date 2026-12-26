import QOU.Transcendental.MathlibExt.HomogeneousRepresentation.LieHomRepAeEq

/-!
# The representation of a group on `Lᵖ` of a homogeneous space, step 15 of 19: `isOpenPosMeasure_of_smulInvariant`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousRepresentation`.

Archimedean step: T3 `HomogeneousRepresentation.isOpenPosMeasure_of_smulInvariant`
-/

set_option autoImplicit false

namespace MathlibExt.HomogeneousRepresentation

open MeasureTheory Set Function SmoothVectors
open scoped ENNReal ContDiff Topology

/-- An invariant measure on a homogeneous space, not zero, is positive on open sets. -/
theorem isOpenPosMeasure_of_smulInvariant {G Y : Type*} [Group G] [TopologicalSpace G]
    [TopologicalSpace Y] [MeasurableSpace Y] [MulAction G Y] [MulAction.IsPretransitive G Y]
    [ContinuousConstSMul G Y] [SecondCountableTopology Y] [OpensMeasurableSpace Y] {ν : Measure Y}
    [SMulInvariantMeasure G Y ν] (hν : ν ≠ 0) : ν.IsOpenPosMeasure where
  open_pos U hU hne h0 := by
    obtain ⟨y, hy⟩ := hne
    have ho (g : G) : IsOpen ((g • ·) ⁻¹' U : Set Y) := hU.preimage (continuous_const_smul g)
    obtain ⟨T, hT, hT'⟩ := TopologicalSpace.isOpen_iUnion_countable _ ho
    refine hν (Measure.measure_univ_eq_zero.mp ?_)
    have huniv : (⋃ g : G, ((g • ·) ⁻¹' U : Set Y)) = univ := by
      refine eq_univ_of_forall fun z => ?_
      obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G z y
      exact mem_iUnion.mpr ⟨g, by rwa [mem_preimage, hg]⟩
    rw [← huniv, ← hT', measure_biUnion_null_iff hT]
    intro g _
    rw [SMulInvariantMeasure.measure_preimage_smul g hU.measurableSet, h0]

end MathlibExt.HomogeneousRepresentation
