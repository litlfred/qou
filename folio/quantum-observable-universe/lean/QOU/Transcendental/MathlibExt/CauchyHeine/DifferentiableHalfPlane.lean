import QOU.Transcendental.MathlibExt.CauchyHeine.DifferentiableBorel

/-!
# Laplace integrals in the variable `1/t` are holomorphic on a half plane

One step of the chain in `FurtherSingularities.lean`.

If `g` grows more slowly than every `e^{ε/t}`, then `∫ g(t) e^{−δ/t} t⁻² dt` is holomorphic for `Re δ > 0`. Near
a point `δ₀` take `g(t) e^{−δ₀/t}` as the weight and use the result for discs.

Archimedean step: T3 differentiableOn_halfPlane
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **A Laplace integral is holomorphic on the right half plane.** -/
theorem differentiableOn_halfPlane {r : ℝ} {g : ℝ → ℂ} (hg : AEStronglyMeasurable g (volume.restrict (Ioc 0 r)))
    (hC : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ t ∈ Ioc 0 r, ‖g t‖ ≤ C * Real.exp (ε / t)) :
    DifferentiableOn ℂ (fun δ : ℂ => ∫ t in Ioc 0 r, g t * (exp (-(δ * (t : ℂ)⁻¹)) * (t : ℂ)⁻¹ ^ 2))
      {δ | 0 < δ.re} := by
  intro δ₀ h0
  have h0' : 0 < δ₀.re := h0
  obtain ⟨C, hC⟩ := hC (δ₀.re / 2) (by linarith)
  have mv : AEStronglyMeasurable (fun t : ℝ => -(t : ℂ)⁻¹) (volume.restrict (Ioc 0 r)) :=
    (Measurable.neg (Measurable.inv (by fun_prop))).aestronglyMeasurable
  have mw : AEStronglyMeasurable (fun t : ℝ => g t * exp (-(δ₀ * (t : ℂ)⁻¹))) (volume.restrict (Ioc 0 r)) :=
    hg.mul (Measurable.aestronglyMeasurable (by fun_prop))
  have key := differentiableOn_borel (A := δ₀.re / 2) mw mv (by
    refine (integrable_const C).mono' (mw.norm.mul (Real.continuous_exp.comp_aestronglyMeasurable
      (mv.norm.const_mul _))) ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht => ?_))
    rw [Real.norm_of_nonneg (by positivity), norm_mul, norm_neg, norm_inv, norm_real,
      Real.norm_of_nonneg ht.1.le, norm_exp, neg_re, ← ofReal_inv, re_mul_ofReal]
    calc _ ≤ C * Real.exp (δ₀.re / 2 / t) * Real.exp (-(δ₀.re * t⁻¹)) * Real.exp (δ₀.re / 2 * t⁻¹) := by
          gcongr; exact hC t ht
      _ = C := by
          rw [mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add,
            show δ₀.re / 2 / t + (-(δ₀.re * t⁻¹) + δ₀.re / 2 * t⁻¹) = 0 by ring, Real.exp_zero, mul_one])
  have k1 := key.differentiableAt (x := δ₀ - δ₀) (by
    rw [sub_self]; exact Metric.ball_mem_nhds 0 (by linarith))
  have k0 := k1.comp δ₀ (f := fun δ : ℂ => δ - δ₀) (by fun_prop)
  refine (k0.congr_of_eventuallyEq (Eventually.of_forall fun δ => ?_)).differentiableWithinAt
  refine integral_congr_ae (Eventually.of_forall fun t => ?_)
  simp only
  rw [show exp (-(δ * (t : ℂ)⁻¹)) = exp (-(δ₀ * (t : ℂ)⁻¹)) * exp ((δ - δ₀) * -(t : ℂ)⁻¹) by
    rw [← exp_add]; congr 1; ring]
  ring

end Complex.CauchyHeine
