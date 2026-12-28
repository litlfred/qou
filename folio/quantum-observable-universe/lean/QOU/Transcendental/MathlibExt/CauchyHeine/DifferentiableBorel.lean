import QOU.Transcendental.MathlibExt.AnalyticIntegral
import QOU.Transcendental.MathlibExt.CauchyHeine.IntegrableMoment

/-!
# The Borel transform is holomorphic

One step of the chain in `CauchyHeine.lean`.

If `‖w‖ e^{A ‖v‖}` is integrable, then `ζ ↦ ∫ w v² e^{ζ v}` is holomorphic on the disc of radius `A`.

Archimedean step: T3 differentiableOn_borel
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **`∫ w v² e^{ζ v}` is holomorphic** for `‖ζ‖ < A`. -/
theorem differentiableOn_borel {X : Type*} [MeasurableSpace X] {μ : Measure X} {w v : X → ℂ} {A : ℝ}
    (hw : AEStronglyMeasurable w μ) (hv : AEStronglyMeasurable v μ)
    (h : Integrable (fun x => ‖w x‖ * Real.exp (A * ‖v x‖)) μ) :
    DifferentiableOn ℂ (fun ζ => ∫ x, w x * (v x ^ 2 * exp (ζ * v x)) ∂μ) (Metric.ball 0 A) := by
  intro ζ hζ
  rw [mem_ball_zero_iff] at hζ
  obtain ⟨B, h1, h2⟩ := exists_between hζ
  have hn : ∀ᶠ p : ℂ × ℂ in 𝓝 (ζ, 0), ‖p.1‖ < B :=
    (continuous_fst.norm.tendsto (ζ, (0 : ℂ))).eventually (gt_mem_nhds h1)
  have key : AnalyticAt ℂ (fun p : ℂ × ℂ => ∫ x, w x * (v x ^ 2 * exp (p.1 * v x)) ∂μ) (ζ, 0) :=
    analyticAt_integral (μ := μ) (p₀ := (ζ, 0))
    (F := fun p x => w x * (v x ^ 2 * exp (p.1 * v x)))
    (g := fun x => ‖w x‖ * (‖v x‖ ^ 2 * Real.exp (B * ‖v x‖)))
    (Eventually.of_forall fun p => hw.mul ((hv.pow 2).mul
      (continuous_exp.comp_aestronglyMeasurable (hv.const_mul p.1))))
    (Eventually.of_forall fun p x => analyticAt_const.mul
      (analyticAt_const.mul (analyticAt_fst.mul analyticAt_const).cexp))
    (by
      filter_upwards [hn] with p hp x
      rw [norm_mul, norm_mul, norm_pow]
      gcongr
      refine (norm_exp_le_exp_norm _).trans (Real.exp_le_exp.2 ?_)
      rw [norm_mul]; gcongr)
    (integrable_moment hw hv h h2 2)
  have i : AnalyticAt ℂ (fun ζ : ℂ => (ζ, (0 : ℂ))) ζ := analyticAt_id.prod analyticAt_const
  exact (AnalyticAt.comp' (f := fun ζ : ℂ => (ζ, (0 : ℂ))) (x := ζ) key i).differentiableAt.differentiableWithinAt

end Complex.CauchyHeine
