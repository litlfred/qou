import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.HasFDerivAtSlice

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 5 of 8: `hasFDerivAt_integral_unitInterval`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `hasFDerivAt_integral_unitInterval`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

section Derivative

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Differentiation under the integral sign over `[0, 1]`, for a `C¹` integrand. -/
theorem hasFDerivAt_integral_unitInterval {W : Set (E × ℝ)} (hW : IsOpen W) {f : E × ℝ → V}
    (hf : ContDiffOn ℝ 1 f W) {x : E} (hx : ∀ t ∈ Icc (0 : ℝ) 1, (x, t) ∈ W) :
    HasFDerivAt (fun y => ∫ t in (0 : ℝ)..1, f (y, t))
      (∫ t in (0 : ℝ)..1, fderivFst f (x, t)) x := by
  have hf' : ContinuousOn (fderivFst f) W :=
    (hf.continuousOn_fderiv_of_isOpen hW le_rfl).clm_comp continuousOn_const
  obtain ⟨ε, hε, C, hC⟩ := exists_ball_bound hW hf' hx
  refine intervalIntegral.hasFDerivAt_integral_of_dominated_of_fderiv_le (𝕜 := ℝ)
    (F := fun y t => f (y, t)) (F' := fun y t => fderivFst f (y, t)) (s := Metric.ball x ε) (bound := fun _ => C) (Metric.ball_mem_nhds x hε)
    ?_ ?_ ?_ ?_ intervalIntegrable_const ?_
  · filter_upwards [ball_mem_nhds x hε] with y hy
    exact aestronglyMeasurable_uIoc (continuousOn_slice hf.continuousOn fun t ht => (hC y hy t ht).1)
  · refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le zero_le_one]
    exact continuousOn_slice hf.continuousOn hx
  · exact aestronglyMeasurable_uIoc (continuousOn_slice hf' hx)
  · exact Eventually.of_forall fun t ht y hy => (hC y hy t (uIoc_subset_Icc_of_le zero_le_one ht)).2
  · exact Eventually.of_forall fun t ht y hy =>
      hasFDerivAt_slice hW hf (hC y hy t (uIoc_subset_Icc_of_le zero_le_one ht)).1

end Derivative

end MathlibExt
