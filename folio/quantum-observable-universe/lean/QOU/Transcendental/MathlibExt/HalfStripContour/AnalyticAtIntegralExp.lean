import QOU.Transcendental.MathlibExt.AnalyticIntegral

/-!
# Analyticity of an integral of exponentials

One step of the chain in `HalfStripContour.lean`.

Near `ζ₀` the integrand is bounded by `‖φ‖ e^{Re(ζ₀c) + ε‖c‖}`.

Archimedean step: T3 analyticAt_integral_exp
-/

set_option autoImplicit false

namespace Complex.HalfStrip

open Set Filter Topology MeasureTheory

/-- **An integral `∫ φ(t) e^{ζ c(t)} dμ(t)` is analytic where it converges with a margin.** -/
theorem analyticAt_integral_exp {α : Type*} [MeasurableSpace α] {μ : Measure α} {φ c : α → ℂ} {ζ₀ : ℂ} {ε : ℝ}
    (hε : 0 < ε) (hφ : AEStronglyMeasurable φ μ) (hc : AEStronglyMeasurable c μ)
    (hi : Integrable (fun t => ‖φ t‖ * Real.exp ((ζ₀ * c t).re + ε * ‖c t‖)) μ) :
    AnalyticAt ℂ (fun ζ => ∫ t, φ t * exp (ζ * c t) ∂μ) ζ₀ := by
  have key : AnalyticAt ℂ (fun p : ℂ × ℂ => ∫ t, φ t * exp (p.1 * c t) ∂μ) (ζ₀, 0) := by
    refine analyticAt_integral (F := fun p t => φ t * exp (p.1 * c t))
      (Eventually.of_forall fun p => hφ.mul (continuous_exp.comp_aestronglyMeasurable (hc.const_mul p.1)))
      (Eventually.of_forall fun p t => ?_) ?_ hi
    · exact analyticAt_const.mul (AnalyticAt.cexp (analyticAt_fst.mul analyticAt_const))
    · have : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ₀, 0), ‖p.1 - ζ₀‖ < ε := by
        have : Tendsto (fun p : ℂ × ℂ => ‖p.1 - ζ₀‖) (𝓝 (ζ₀, 0)) (𝓝 0) := by
          have h : Continuous fun p : ℂ × ℂ => ‖p.1 - ζ₀‖ := by fun_prop
          simpa using h.tendsto (ζ₀, 0)
        exact this.eventually (gt_mem_nhds hε)
      filter_upwards [this] with p hp t
      rw [norm_mul, norm_exp]
      gcongr
      have h1 : (p.1 * c t).re = (ζ₀ * c t).re + ((p.1 - ζ₀) * c t).re := by rw [← add_re]; ring_nf
      have h2 : ((p.1 - ζ₀) * c t).re ≤ ε * ‖c t‖ := by
        refine (re_le_norm _).trans ?_
        rw [norm_mul]; gcongr
      linarith
  exact key.comp' (f := fun ζ : ℂ => (ζ, (0 : ℂ))) (analyticAt_id.prod analyticAt_const)

end Complex.HalfStrip
