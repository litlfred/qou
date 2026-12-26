import Mathlib.MeasureTheory.Constructions.Polish.EmbeddingReal
import Mathlib.MeasureTheory.Function.LpSeminorm.Basic
import Mathlib.MeasureTheory.Group.FundamentalDomain
import Mathlib.MeasureTheory.Measure.Haar.Quotient
import MathlibExt.OrbitSelect

/-!
# The invariant measure on the quotient by a group with a set of representatives of finite measure, step 1 of 4: `smulInvariantMeasure`

The overview is in `QOU.Transcendental.MathlibExt.QuotientMeasure`.

Archimedean step: T3 `QuotientMeasure.smulInvariantMeasure`
-/

namespace MathlibExt.QuotientMeasure

open Set MeasureTheory TopologicalSpace
open scoped ENNReal Topology Pointwise

attribute [-instance] Quotient.instMeasurableSpace Quot.instMeasurableSpace

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PolishSpace G]
  [MeasurableSpace G] [BorelSpace G] (l : Measure G) {Λ : Subgroup G} [Countable Λ] {D : Set G}

variable [l.IsMulLeftInvariant] [l.IsMulRightInvariant] [MeasurableSpace (G ⧸ Λ)]
  [BorelSpace (G ⧸ Λ)] {F : Set G}

/-- The image of the measure on a fundamental domain. -/
noncomputable def quotientMeasure (Λ : Subgroup G) [MeasurableSpace (G ⧸ Λ)] (F : Set G) :
    Measure (G ⧸ Λ) :=
  (l.restrict F).map ((↑) : G → G ⧸ Λ)

omit [PolishSpace G] in
theorem smulInvariantMeasure (hF : IsFundamentalDomain Λ.op F l) :
    SMulInvariantMeasure G (G ⧸ Λ) (quotientMeasure l Λ F) where
  measure_preimage_smul g s hs := by
    have hm := (QuotientGroup.continuous_mk (N := Λ)).measurable
    have hs' : MeasurableSet ((fun y : G ⧸ Λ => g • y) ⁻¹' s) :=
      hs.preimage (continuous_const_smul g).measurable
    rw [quotientMeasure, Measure.map_apply hm hs', Measure.map_apply hm hs,
      Measure.restrict_apply (hm hs'), Measure.restrict_apply (hm hs)]
    have h₁ : ((↑) : G → G ⧸ Λ) ⁻¹' ((fun y : G ⧸ Λ => g • y) ⁻¹' s) ∩ F =
        (fun x => g * x) ⁻¹' (((↑) : G → G ⧸ Λ) ⁻¹' s ∩ g • F) := by
      ext x
      simp only [mem_inter_iff, mem_preimage, ← smul_eq_mul, smul_mem_smul_set_iff]
      rfl
    rw [h₁, measure_preimage_mul]
    refine (hF.smul_of_comm g).measure_set_eq hF (hm hs) fun γ => ?_
    ext x
    change ((x * MulOpposite.unop (γ : Gᵐᵒᵖ) : G) : G ⧸ Λ) ∈ s ↔ (x : G ⧸ Λ) ∈ s
    rw [QuotientGroup.mk_mul_of_mem x (Subgroup.mem_op.1 γ.2)]

end MathlibExt.QuotientMeasure
