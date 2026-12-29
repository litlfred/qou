import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel.LaplaceOne

/-!
# A kernel for the `q`-Laplace transform, in the variable `log`

`LaplaceKernel` keeps the properties that the Gaussian kernel (on a ray) and the theta kernel (on a spiral) share.
The variable is `u = log ξ`, the base is `p = e^ℓ`, and `lap` is the transform.

Archimedean step: T2 differentiableOn_laplace
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology

namespace LaplaceKernel

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} (L : LaplaceKernel S μ)

variable {L}

/-- **The transform of a bounded function is holomorphic.** -/
theorem differentiableOn_laplace {h : ℂ → ℂ} (hh : L.Bdd h) : DifferentiableOn ℂ
    (L.laplace h) L.D := by
  intro w hw
  obtain ⟨ε, hε, b, hb, hd⟩ := L.dom w hw
  obtain ⟨δ, hδ, hδD⟩ := Metric.isOpen_iff.1 L.D_open w hw
  obtain ⟨hm, C, hC⟩ := hh
  set r := min ε δ / 2 with hr
  have hr0 : 0 < r := by positivity
  have hr1 : r + r ≤ ε := by have := min_le_left ε δ; linarith
  have hr2 : r + r ≤ δ := by have := min_le_right ε δ; linarith
  have hD : ∀ s, ∀ v ∈ Metric.ball w (r + r), HasDerivAt (fun v => L.K (L.ω s - v))
      (-deriv L.K (L.ω s - v)) v := fun s v hv => by
    have h1 := (L.K_diff v (hδD (Metric.ball_subset_ball hr2 hv)) s).hasDerivAt
    simpa [Function.comp_def] using h1.scomp v ((hasDerivAt_id v).const_sub (L.ω s))
  refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := μ) (𝕜 := ℂ)
    (F := fun v s => L.K (L.ω s - v) * h (L.ω s))
    (F' := fun v s => -deriv L.K (L.ω s - v) * h (L.ω s)) (bound := fun s => b s / r * C)
    (Metric.ball_mem_nhds w hr0) ?_ ?_ ?_ ?_ ((hb.div_const r).mul_const C) ?_).2.differentiableAt.differentiableWithinAt
  · exact .of_forall fun v => (L.K_meas.comp (L.ω_meas.sub_const v)).aestronglyMeasurable.mul hm
  · exact integrable_K_mul hw ⟨hm, C, hC⟩
  · exact ((measurable_deriv L.K).comp (L.ω_meas.sub_const w)).neg.aestronglyMeasurable.mul hm
  · refine .of_forall fun s v hv => ?_
    rw [norm_mul]
    have hsub : ∀ z ∈ Metric.closedBall v r, z ∈ Metric.ball w (r + r) := fun z hz => by
      rw [Metric.mem_ball] at hv ⊢; rw [Metric.mem_closedBall] at hz
      linarith [dist_triangle z v w]
    have h2 : ‖deriv (fun v => L.K (L.ω s - v)) v‖ ≤ b s / r := by
      refine Complex.norm_deriv_le_of_forall_mem_sphere_norm_le hr0 ⟨fun z hz =>
        (hD s z (hsub z (Metric.ball_subset_closedBall
            hz))).differentiableAt.differentiableWithinAt, ?_⟩ ?_
      · rw [closure_ball v hr0.ne']
        exact fun z hz => (hD s z (hsub z hz)).continuousAt.continuousWithinAt
      · exact fun z hz => hd s z (Metric.ball_subset_ball hr1
          (hsub z (Metric.sphere_subset_closedBall hz)))
    rw [(hD s v (hsub v (Metric.mem_closedBall_self hr0.le))).deriv] at h2
    exact mul_le_mul h2 (hC s) (norm_nonneg _) ((norm_nonneg _).trans h2)
  · exact .of_forall fun s v hv =>
      (hD s v (Metric.ball_subset_ball (by linarith) hv)).mul_const _

end LaplaceKernel

end MathlibExt.TwoLevel
