import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableBorel

/-!
# The arc of a Laplace integral is entire

One step of the chain in `FurtherSingularities.lean`.

On the arc `|τ| = r` the weight is bounded, so the integral converges for every parameter.

Archimedean step: T3 differentiable_arc
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The integral over an arc is an entire function.** -/
theorem differentiable_arc {r α β : ℝ} {L : ℂ → ℂ} (hr : 0 < r) (h : α ≤ β)
    (dL : ∀ θ ∈ Icc α β, DifferentiableAt ℂ L (r * exp (θ * I))) :
    Differentiable ℂ (fun η : ℂ => ∫ θ in α..β, L (r * exp (θ * I)) *
      ((r * exp (θ * I))⁻¹ ^ 2 * exp (η * (r * exp (θ * I))⁻¹)) * (r * exp (θ * I) * I)) := by
  have p0 : ∀ θ : ℝ, (r : ℂ) * exp (θ * I) ≠ 0 := fun θ =>
    mul_ne_zero (by exact_mod_cast hr.ne') (exp_ne_zero _)
  have c1 : ContinuousOn (fun θ : ℝ => L (r * exp (θ * I)) * (r * exp (θ * I) * I)) (Icc α β) :=
    fun θ hθ => (((dL θ hθ).continuousAt.comp (f := fun θ : ℝ => (r : ℂ) * exp (θ * I))
      (by fun_prop)).mul (by fun_prop)).continuousWithinAt
  have mw := (c1.mono Ioc_subset_Icc_self).aestronglyMeasurable (μ := volume) measurableSet_Ioc
  have cv : Continuous fun θ : ℝ => ((r : ℂ) * exp (θ * I))⁻¹ := Continuous.inv₀ (by fun_prop) p0
  intro η
  have key := differentiableOn_borel (A := ‖η‖ + 1) mw cv.aestronglyMeasurable
    (((c1.norm.mul (f := fun θ : ℝ => ‖L (r * exp (θ * I)) * (r * exp (θ * I) * I)‖)
      (g := fun θ : ℝ => Real.exp ((‖η‖ + 1) * ‖((r : ℂ) * exp (θ * I))⁻¹‖))
      (Real.continuous_exp.comp (continuous_const.mul cv.norm)).continuousOn).integrableOn_Icc).mono_set
        Ioc_subset_Icc_self)
  have k := key.differentiableAt (x := η) (Metric.isOpen_ball.mem_nhds (by
    rw [mem_ball_zero_iff]; linarith))
  refine k.congr_of_eventuallyEq (Eventually.of_forall fun η => ?_)
  simp only
  rw [intervalIntegral.integral_of_le h]
  exact integral_congr_ae (Eventually.of_forall fun θ => by simp only; ring)

end Complex.CauchyHeine
