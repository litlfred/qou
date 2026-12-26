import Mathlib.Topology.MetricSpace.HausdorffDimension
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# A point of the 3-sphere off two closed curves: `lipschitz`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ExistsPoint`.

Archimedean step: T3 `lipschitz`


-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- A closed curve is Lipschitz. -/
lemma Closed4.lipschitz {a : ℝ} {x : ℝ → E4} (h : Closed4 a x) :
    ∃ L : NNReal, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 a, s ≤ t → ‖x t - x s‖ ≤ L * (t - s) := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B.toNNReal, fun s hs t ht hst => ?_⟩
  have hI : Icc s t ⊆ Icc 0 a := Icc_subset_Icc hs.1 ht.2
  have hO : Ioo s t ⊆ Ioo 0 a := Ioo_subset_Ioo hs.1 ht.2
  have hae : ∀ᵐ r ∂volume, r ∈ Ioc s t → ‖deriv x r‖ ≤ B.toNNReal := by
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton t)).measure_zero volume)] with r h2 h1
    exact (hB r ⟨hO ⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩).2.trans (Real.le_coe_toNNReal B)
  have hi : IntervalIntegrable (deriv x) volume s t := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hst]
    haveI : IsFiniteMeasure (volume.restrict (Ioc s t)) := ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
    exact Integrable.of_bound (measurable_deriv x).aestronglyMeasurable _ ((ae_restrict_iff' measurableSet_Ioc).2 hae)
  rw [← integral_eq_of_hasDerivAt_off_countable_of_le x (deriv x) hst hC (h.cont.mono hI)
    (fun r hr => (hB r ⟨hO hr.1, hr.2⟩).1.hasDerivAt) hi]
  have := intervalIntegral.norm_integral_le_of_norm_le_const_ae (a := s) (b := t) (f := deriv x) (C := B.toNNReal)
    (by rwa [uIoc_of_le hst])
  rwa [abs_of_nonneg (sub_nonneg.2 hst)] at this

end QOU.FluidDynamics.S3
