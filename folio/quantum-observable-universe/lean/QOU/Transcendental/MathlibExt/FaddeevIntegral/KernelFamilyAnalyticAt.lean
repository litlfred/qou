/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.OsgoodLemma.DifferentiableAtIntegralOfDominated
import QOU.Transcendental.MathlibExt.OsgoodLemma
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ContinuousContour
import QOU.Transcendental.MathlibExt.FaddeevIntegral.KernelFamilyNear

/-!
# The integral is analytic in `w` and in the parameter jointly

Archimedean step: T3 `KernelFamily.analyticAt`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b b₀ w₀ : ℂ} {H : ℂ → ℝ → ℂ} {ρ : ℂ → ℝ}

/-- The integral is analytic in `w` and in the parameter jointly. -/
theorem KernelFamily.analyticAt (F : KernelFamily H ρ b₀) (c : ℝ) (h0 : 0 < w₀.re) (h1 : w₀.re < ρ b₀) :
    AnalyticAt ℂ (fun p : ℂ × ℂ => ∫ x, exp (p.1 * contour c x) * H p.2 x) (w₀, b₀) := by
  obtain ⟨ε, hε, C, hC⟩ := F.near c h0 h1
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.1 hC
  have hg := (RamanujanMaster.integrable_exp_neg_mul_abs hε).const_mul C
  have hl := continuous_contour c
  have hmeas : ∀ p ∈ ball (w₀, b₀) r, AEStronglyMeasurable (fun x => exp (p.1 * contour c x) * H p.2 x) volume :=
    fun p hp => Continuous.aestronglyMeasurable (by have := (hrU hp).1; fun_prop)
  refine analyticAt_of_separately isOpen_ball (fun p hp => ?_) (fun p hp => ?_) (fun p hp => ?_)
    (mem_ball_self hr)
  · refine ContinuousAt.continuousWithinAt (continuousAt_of_dominated
      (eventually_of_mem (isOpen_ball.mem_nhds hp) hmeas)
      (eventually_of_mem (isOpen_ball.mem_nhds hp) fun q hq => Eventually.of_forall (hrU hq).2.2) hg
      (Eventually.of_forall fun x => ?_))
    have h2 : ContinuousAt (fun q : ℂ × ℂ => H q.2 x) p :=
      ContinuousAt.comp (g := fun b => H b x) (f := Prod.snd) ((hrU hp).2.1 x).continuousAt continuousAt_snd
    exact ContinuousAt.mul (by fun_prop) h2
  · obtain ⟨s, hs, hsU⟩ := Metric.mem_nhds_iff.1 (isOpen_ball.mem_nhds hp)
    have hin : ∀ z ∈ ball p.1 s, (z, p.2) ∈ ball (w₀, b₀) r := fun z hz => hsU (by
      rw [mem_ball, Prod.dist_eq]; simpa using hz)
    exact differentiableAt_integral_of_dominated hs (fun z hz => hmeas _ (hin z hz))
      (fun x z _ => by
        have : Differentiable ℂ fun z : ℂ => exp (z * contour c x) * H p.2 x :=
          ((differentiable_id.mul_const _).cexp).mul_const _
        exact this.differentiableAt.differentiableWithinAt) (fun z hz x => (hrU (hin z hz)).2.2 x) hg
  · obtain ⟨s, hs, hsU⟩ := Metric.mem_nhds_iff.1 (isOpen_ball.mem_nhds hp)
    have hin : ∀ z ∈ ball p.2 s, (p.1, z) ∈ ball (w₀, b₀) r := fun z hz => hsU (by
      rw [mem_ball, Prod.dist_eq]; simpa using hz)
    exact differentiableAt_integral_of_dominated hs (fun z hz => hmeas _ (hin z hz))
      (fun x z hz => ((show DifferentiableAt ℂ (fun b => H b x) z from (hrU (hin z hz)).2.1 x).const_mul
        (exp (p.1 * contour c x))).differentiableWithinAt)
      (fun z hz x => (hrU (hin z hz)).2.2 x) hg

end Complex.Faddeev
