import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.GroupTheory.GroupAction.Quotient
import Mathlib.MeasureTheory.Group.Action
import QOU.Transcendental.MathlibExt.HomogeneousForms

/-!
# An invariant form with an integrable family of primitives is zero, step 1 of 5: `Averageable.apply_fderiv_integral`

The overview is in `QOU.Transcendental.MathlibExt.AveragedForms`.

Archimedean step: T3 `SmoothForms.Averageable.apply_fderiv_integral`
-/

namespace MathlibExt.SmoothForms

open MeasureTheory Set TopologicalSpace ManifoldForms
open scoped Topology ContDiff

section Dominated

variable {E Y V W : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V]
  [NormedSpace ℝ V] [NormedAddCommGroup W] [NormedSpace ℝ W] [MeasurableSpace Y] {μ : Measure Y}

/-- A family of functions on `U` that can be integrated and differentiated under the integral. -/
structure Averageable (μ : Measure Y) (U : Set E) (f : Y → E → V) : Prop where
  integrable (x : E) : x ∈ U → Integrable (fun y => f y x) μ
  measurable (x : E) : x ∈ U → AEStronglyMeasurable (fun y => fderiv ℝ (f y) x) μ
  bound (x : E) : x ∈ U → ∃ s ∈ 𝓝 x, ∃ B : Y → ℝ, Integrable B μ ∧
    ∀ᵐ y ∂μ, ∀ z ∈ s, ‖fderiv ℝ (f y) z‖ ≤ B y

/-- The integral can be differentiated under the integral sign, and a linear map can be applied
to the derivative before the integration. -/
theorem Averageable.apply_fderiv_integral [CompleteSpace V] [CompleteSpace W] {U : Set E}
    (hU : IsOpen U) {f : Y → E → V} (h : Averageable μ U f)
    (hf : ∀ y, ∀ x ∈ U, DifferentiableAt ℝ (f y) x) (Φ : (E →L[ℝ] V) →L[ℝ] W) {x : E}
    (hx : x ∈ U) : Φ (fderiv ℝ (fun z => ∫ y, f y z ∂μ) x) = ∫ y, Φ (fderiv ℝ (f y) x) ∂μ := by
  obtain ⟨s, hs, B, hB, hb⟩ := h.bound x hx
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (Filter.inter_mem hs (hU.mem_nhds hx))
  have h₁ : HasFDerivAt (fun z => ∫ y, f y z ∂μ) (∫ y, fderiv ℝ (f y) x ∂μ) x := by
    refine hasFDerivAt_integral_of_dominated_of_fderiv_le (F' := fun z y => fderiv ℝ (f y) z) (Metric.ball_mem_nhds x hε)
      ?_ (h.integrable x hx) (h.measurable x hx) ?_ hB
      (Filter.Eventually.of_forall fun y z hz => (hf y z (hball hz).2).hasFDerivAt)
    · filter_upwards [hU.mem_nhds hx] with z hz using (h.integrable z hz).aestronglyMeasurable
    · filter_upwards [hb] with y hy z hz using hy z (hball hz).1
  rw [h₁.fderiv]
  exact (Φ.integral_comp_comm (hB.mono' (h.measurable x hx)
    (hb.mono fun y hy => hy x (mem_of_mem_nhds hs)))).symm

end Dominated

end MathlibExt.SmoothForms
