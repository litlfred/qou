import QOU.Transcendental.MathlibExt.CompactSurface.CauchyTransform.CauchyEq

/-!
# The Cauchy transform on the plane

`dzbar_cauchy`: for `g` of class `C¹` with compact support, `cauchy g z = π⁻¹ ∫ g(w) / (z − w)`
solves `∂̄ u = g`. `cauchy_differentiableAt`: it is holomorphic outside the unit disc if `g`
vanishes there.

Archimedean step: T3 cauchy_differentiableAt
-/

set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real

namespace Dolbeault

/-- The Cauchy transform is holomorphic outside the support. -/
theorem cauchy_differentiableAt {g : ℂ → ℂ} (hg : ContinuousOn g (Metric.closedBall 0 1))
    (h1 : ∀ w, 1 < ‖w‖ → g w = 0)
    {z : ℂ} (hz : 1 < ‖z‖) : DifferentiableAt ℂ (cauchy g) z := by
  have e : cauchy g = fun z => (π : ℂ)⁻¹ * ∫ w in Metric.closedBall 0 1, (z - w)⁻¹ * g w :=
    funext (cauchy_eq h1)
  rw [e]
  refine DifferentiableAt.const_mul ?_ _
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : ℂ) 1).exists_bound_of_continuousOn hg
  set ε := (‖z‖ - 1) / 2 with hε
  have hε0 : 0 < ε := by rw [hε]; linarith
  have hfar : ∀ x ∈ Metric.ball z ε, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ε ≤ ‖x - w‖ :=
    fun x hx w hw => by
      rw [mem_ball_iff_norm] at hx
      rw [mem_closedBall_zero_iff] at hw
      have h2 : ‖z‖ ≤ ‖x - z‖ + ‖x - w‖ + ‖w‖ := by
        calc ‖z‖ = ‖-(x - z) + (x - w) + w‖ := by congr 1; ring
          _ ≤ ‖-(x - z)‖ + ‖x - w‖ + ‖w‖ := norm_add₃_le
          _ = _ := by rw [norm_neg]
      linarith
  have hne : ∀ x ∈ Metric.ball z ε, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, x - w ≠ 0 :=
    fun x hx w hw => norm_pos_iff.1 (hε0.trans_le (hfar x hx w hw))
  have hcont : ∀ x ∈ Metric.ball z ε, ContinuousOn (fun w => (x - w)⁻¹ * g w)
      (Metric.closedBall 0 1) := fun x hx =>
    ((continuousOn_const.sub continuousOn_id).inv₀ (hne x hx)).mul hg
  have hz' : z ∈ Metric.ball z ε := Metric.mem_ball_self hε0
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (x₀ := z) (μ := volume.restrict (Metric.closedBall (0 : ℂ) 1)) (F := fun x w => (x - w)⁻¹ * g w)
    (F' := fun x w => -((x - w) ^ 2)⁻¹ * g w) (bound := fun _ => (ε ^ 2)⁻¹ * C)
    (Metric.ball_mem_nhds z hε0) ?_ ?_ ?_ ?_ ?_ ?_
  · exact h.2.differentiableAt
  · filter_upwards [Metric.ball_mem_nhds z hε0] with x hx
    exact (hcont x hx).aestronglyMeasurable measurableSet_closedBall
  · exact (hcont z hz').integrableOn_compact (isCompact_closedBall _ _)
  · refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_closedBall
    exact ((((continuousOn_const.sub continuousOn_id).pow 2).inv₀
      fun w hw => pow_ne_zero 2 (hne z hz' w hw)).neg).mul hg
  · refine (ae_restrict_iff' measurableSet_closedBall).2 (Eventually.of_forall fun w hw x hx => ?_)
    rw [norm_mul, norm_neg, norm_inv, norm_pow]
    exact mul_le_mul (inv_anti₀ (by positivity) (pow_le_pow_left₀ hε0.le (hfar x hx w hw) 2))
      (hC w hw) (norm_nonneg _) (by positivity)
  · exact integrableOn_const (by simp [(isCompact_closedBall (0 : ℂ) 1).measure_lt_top.ne])
  · refine (ae_restrict_iff' measurableSet_closedBall).2 (Eventually.of_forall fun w hw x hx => ?_)
    have h3 : HasDerivAt (fun x => x - w) 1 x := (hasDerivAt_id x).sub_const w
    have h4 := (h3.inv (hne x hx w hw)).mul_const (g w)
    convert h4 using 1
    ring

end Dolbeault
