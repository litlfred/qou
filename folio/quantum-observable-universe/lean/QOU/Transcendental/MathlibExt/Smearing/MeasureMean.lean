/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.Smear
import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Measure.Real

/-!
# A bi-invariant measure as an invariant mean

A measure on a group that is invariant under left and right translations, such as Haar measure on a
unimodular group, gives an additive real function on its measurable sets of finite measure, invariant
under translations (`measureMean`). This is the only place where a measure enters the smearing
construction of `MathlibExt.Smearing.Smear`.

Archimedean step: T3 measureMean_nonneg
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open MeasureTheory

/-- The real size of the sets of finite measure, for a bi-invariant measure. -/
def measureMean {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G] (μ : MeasureTheory.Measure G)
    [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] : InvariantMean G ℝ where
  P A := MeasurableSet A ∧ μ A ≠ ⊤
  m := μ.real
  union hA hB := ⟨hA.1.union hB.1, measure_union_ne_top hA.2 hB.2⟩
  inter hA hB := ⟨hA.1.inter hB.1, measure_ne_top_of_subset Set.inter_subset_left hA.2⟩
  m_empty := measureReal_empty
  m_union hA hB hd := measureReal_union hd hB.1 hA.2 hB.2
  left g A _ := by rw [Measure.real, Measure.real, measure_preimage_mul]
  right g A _ := by rw [Measure.real, Measure.real, measure_preimage_mul_right]

theorem measureMean_nonneg {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G]
    (μ : MeasureTheory.Measure G) [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] (A : Set G) :
    0 ≤ (measureMean μ).m A := measureReal_nonneg

end MathlibExt.Smearing
