import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableBorel

/-!
# The part of a Laplace integral away from `0` is entire

One step of the chain in `FurtherSingularities.lean`.

On `[ρ, r]` with `ρ > 0` the exponential is bounded for every parameter.

Archimedean step: T3 differentiable_far
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **The far part of a Laplace integral is an entire function.** -/
theorem differentiable_far {ρ r : ℝ} {g : ℝ → ℂ} (hρ : 0 < ρ) (hg : IntegrableOn g (Ioc ρ r)) :
    Differentiable ℂ (fun δ : ℂ => ∫ t in Ioc ρ r, g t * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2)) := by
  have mv : AEStronglyMeasurable (fun t : ℝ => -(t : ℂ)⁻¹) (volume.restrict (Ioc ρ r)) :=
    (Measurable.neg (Measurable.inv (by fun_prop))).aestronglyMeasurable
  intro δ
  have key := differentiableOn_borel (A := ‖δ‖ + 1) hg.aestronglyMeasurable mv (by
    refine (hg.norm.mul_const (Real.exp ((‖δ‖ + 1) * ρ⁻¹))).mono' (hg.aestronglyMeasurable.norm.mul
      (Real.continuous_exp.comp_aestronglyMeasurable (mv.norm.const_mul _)))
      ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => ?_))
    have t0 : 0 < t := hρ.trans ht.1
    rw [Real.norm_of_nonneg (by positivity), norm_neg, norm_inv, norm_real, Real.norm_of_nonneg t0.le]
    gcongr; exact ht.1.le)
  have k := key.differentiableAt (x := δ) (Metric.isOpen_ball.mem_nhds (by
    rw [mem_ball_zero_iff]; linarith))
  refine k.congr_of_eventuallyEq (Eventually.of_forall fun η => ?_)
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  simp only
  rw [mul_neg, neg_sq]; ring

end Complex.CauchyHeine
