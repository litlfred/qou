import QOU.Transcendental.MathlibExt.QuotientMeasure.LintegralSum

/-!
# The invariant measure on the quotient by a group with a set of representatives of finite measure, step 3 of 4: `isOpenPosMeasure`

The overview is in `QOU.Transcendental.MathlibExt.QuotientMeasure`.

Archimedean step: T3 `QuotientMeasure.isOpenPosMeasure`
-/

namespace MathlibExt.QuotientMeasure

open Set MeasureTheory TopologicalSpace
open scoped ENNReal Topology Pointwise

attribute [-instance] Quotient.instMeasurableSpace Quot.instMeasurableSpace

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  [MeasurableSpace G] [BorelSpace G] (l : Measure G) {Λ : Subgroup G} [Countable Λ] {D : Set G}

variable [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [MeasurableSpace (G ⧸ Λ)]
  [BorelSpace (G ⧸ Λ)] {F : Set G}

omit [PolishSpace G] [l.IsMulLeftInvariant] in
theorem isOpenPosMeasure [l.IsOpenPosMeasure] (hF : IsFundamentalDomain Λ.op F l) :
    (quotientMeasure l Λ F).IsOpenPosMeasure := ⟨fun U hU hne h => by
  have hm := (QuotientGroup.continuous_mk (N := Λ)).measurable
  rw [quotientMeasure, Measure.map_apply hm hU.measurableSet,
    Measure.restrict_apply (hm hU.measurableSet)] at h
  refine (hU.preimage continuous_quot_mk).measure_ne_zero l ?_ (hF.measure_zero_of_invariant _
    (fun γ => ?_) h)
  · obtain ⟨y, hy⟩ := hne
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
    exact ⟨x, hy⟩
  · ext x
    rw [mem_smul_set_iff_inv_smul_mem]
    change ((x * MulOpposite.unop ((γ⁻¹ : Λ.op) : Gᵐᵒᵖ) : G) : G ⧸ Λ) ∈ U ↔ (x : G ⧸ Λ) ∈ U
    rw [QuotientGroup.mk_mul_of_mem x (Subgroup.mem_op.1 (γ⁻¹).2)]⟩

end MathlibExt.QuotientMeasure
