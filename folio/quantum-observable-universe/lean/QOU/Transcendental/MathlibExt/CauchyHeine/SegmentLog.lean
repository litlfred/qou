import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import QOU.Transcendental.MathlibExt.AnalyticIntegral

/-!
# The logarithm in a Cauchy integral along a segment

One step of the chain in `CauchyHeine.lean`.

For `F` holomorphic near the closed disc of radius `s₀`, the integral `∫₀^{s₀} F(−s)/(δ + s) ds` is
`−F(δ) log δ` plus a function of `δ` that is holomorphic on the whole disc of radius `s₀`.

*Why.* Subtract `F(δ)/(δ + s)`. The rest is an integral of difference quotients of `F`, and
`∫₀^{s₀} ds/(δ + s) = log(δ + s₀) − log δ`.

Archimedean step: T3 segment_log
-/

set_option autoImplicit false

namespace Complex.CauchyHeine

open MeasureTheory Set Filter Topology

/-- **A Cauchy integral along a segment**: `∫₀^{s₀} F(−s)/(δ + s) ds` is `−F(δ) log δ` up to a
holomorphic function on the disc of radius `s₀`. -/
theorem segment_log {F : ℂ → ℂ} {ρ s₀ : ℝ} (h0 : 0 < s₀) (h1 : s₀ < ρ)
    (hF : DifferentiableOn ℂ F (Metric.ball 0 ρ)) :
    ∃ k : ℂ → ℂ, DifferentiableOn ℂ k (Metric.ball 0 s₀) ∧ ∀ δ ∈ Metric.ball (0 : ℂ) s₀, 0 < δ.re →
      ∫ s in Ioc 0 s₀, F (-(s : ℂ)) / (δ + s) = k δ - F δ * log δ := by
  have hb : IsOpen (Metric.ball (0 : ℂ) ρ) := Metric.isOpen_ball
  -- a bound for the derivative on the closed disc
  have hK : IsCompact (Metric.closedBall (0 : ℂ) s₀) := isCompact_closedBall _ _
  have hsub : Metric.closedBall (0 : ℂ) s₀ ⊆ Metric.ball 0 ρ := Metric.closedBall_subset_ball h1
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn
    ((hF.deriv hb).continuousOn.mono hsub)
  have lip : ∀ z ∈ Metric.closedBall (0 : ℂ) s₀, ∀ y ∈ Metric.closedBall (0 : ℂ) s₀,
      ‖dslope F z y‖ ≤ M := by
    intro z hz y hy
    rcases eq_or_ne y z with rfl | hne
    · rw [dslope_same]; exact hM _ hy
    · rw [dslope_of_ne _ hne, slope_def_field, norm_div, div_le_iff₀ (norm_pos_iff.2 (sub_ne_zero.2 hne))]
      exact (convex_closedBall (0 : ℂ) s₀).norm_image_sub_le_of_norm_deriv_le
        (fun x hx => (hF x (hsub hx)).differentiableAt (hb.mem_nhds (hsub hx))) hM hz hy
  have mem : ∀ s ∈ Ioc 0 s₀, -(s : ℂ) ∈ Metric.closedBall (0 : ℂ) s₀ := fun s hs => by
    rw [mem_closedBall_zero_iff, norm_neg, norm_real, Real.norm_of_nonneg hs.1.le]; exact hs.2
  -- the difference quotient, cut off to the segment
  let G : ℂ × ℂ → ℝ → ℂ := fun p => (Ioc 0 s₀).indicator fun s => dslope F (-(s : ℂ)) p.1
  have cF : ContinuousOn (fun s : ℝ => F (-(s : ℂ))) (Ioc 0 s₀) :=
    hF.continuousOn.comp (by fun_prop) fun s hs => hsub (mem s hs)
  have mF : ∀ δ : ℂ, AEStronglyMeasurable (fun s : ℝ => dslope F (-(s : ℂ)) δ)
      (volume.restrict (Ioc 0 s₀)) := by
    intro δ
    have m : AEStronglyMeasurable (fun s : ℝ => (F δ - F (-(s : ℂ))) / (δ + s))
        (volume.restrict (Ioc 0 s₀)) :=
      ((aestronglyMeasurable_const.sub (cF.aestronglyMeasurable measurableSet_Ioc)).aemeasurable.div
        (by fun_prop)).aestronglyMeasurable
    refine m.congr ?_
    have ne : ∀ᵐ s : ℝ ∂volume.restrict (Ioc 0 s₀), s ≠ -δ.re :=
      ae_restrict_of_ae (compl_mem_ae_iff.2 (measure_singleton _))
    filter_upwards [ne] with s hs
    rw [dslope_of_ne _ (fun h => hs (by rw [h]; simp)), slope_def_field, sub_neg_eq_add]
  refine ⟨fun δ => (∫ s, G (δ, 0) s) * (-1) + F δ * log (δ + s₀), ?_, ?_⟩
  · intro δ hδ
    have slit : δ + s₀ ∈ slitPlane := Or.inl (by
      have := (abs_re_le_norm δ).trans_lt (mem_ball_zero_iff.1 hδ)
      simp only [add_re, ofReal_re]; linarith [(abs_lt.1 this).1])
    have near : ∀ᶠ p : ℂ × ℂ in 𝓝 (δ, 0), p.1 ∈ Metric.ball (0 : ℂ) s₀ :=
      continuous_fst.continuousAt.eventually (Metric.isOpen_ball.mem_nhds hδ)
    have key := analyticAt_integral (μ := volume) (p₀ := (δ, 0)) (F := G)
      (g := (Ioc 0 s₀).indicator fun _ => M)
      (Eventually.of_forall fun p => (aestronglyMeasurable_indicator_iff measurableSet_Ioc).2 (mF p.1))
      (by
        filter_upwards [near] with p hp s
        by_cases hs : s ∈ Ioc 0 s₀
        · simp only [G, indicator_of_mem hs]
          have hs' := hsub (mem s hs)
          have d : DifferentiableOn ℂ (dslope F (-(s : ℂ))) (Metric.ball 0 ρ) :=
            (differentiableOn_dslope (hb.mem_nhds hs')).2 hF
          exact AnalyticAt.comp' (g := dslope F (-(s : ℂ))) (f := fun p : ℂ × ℂ => p.1)
            (d.analyticAt (hb.mem_nhds (Metric.ball_subset_ball h1.le hp))) analyticAt_fst
        · simp only [G, indicator_of_notMem hs]; exact analyticAt_const)
      (by
        filter_upwards [near] with p hp s
        by_cases hs : s ∈ Ioc 0 s₀
        · simp only [G, indicator_of_mem hs]
          exact lip _ (mem s hs) _ (Metric.ball_subset_closedBall hp)
        · simp only [G, indicator_of_notMem hs, norm_zero, le_refl])
      ((integrable_indicator_iff measurableSet_Ioc).2 (integrableOn_const (by simp)))
    have k1 := (AnalyticAt.comp' (g := fun p : ℂ × ℂ => ∫ s, G p s) (f := fun δ => (δ, (0 : ℂ))) key
      (analyticAt_id.prod analyticAt_const)).differentiableAt
    have k2 := (hF δ (Metric.ball_subset_ball h1.le hδ)).differentiableAt
      (hb.mem_nhds (Metric.ball_subset_ball h1.le hδ))
    exact ((k1.mul_const _).add (k2.mul ((differentiableAt_id.add_const _).clog slit))).differentiableWithinAt
  · intro δ hδ hre
    have ne : ∀ s : ℝ, 0 ≤ s → δ + s ≠ 0 := fun s hs h => by
      have := congrArg re h; simp at this; linarith
    have hδ' := Metric.ball_subset_closedBall hδ
    have e1 : ∫ s, G (δ, 0) s = ∫ s in Ioc 0 s₀, dslope F (-(s : ℂ)) δ :=
      integral_indicator measurableSet_Ioc
    have i1 : IntegrableOn (fun s : ℝ => dslope F (-(s : ℂ)) δ) (Ioc 0 s₀) :=
      (integrableOn_const (C := M) (by simp)).mono' (mF δ) ((ae_restrict_iff' measurableSet_Ioc).2
        (Eventually.of_forall fun s hs => lip _ (mem s hs) _ hδ'))
    have c : ContinuousOn (fun s : ℝ => F δ / (δ + s)) (uIcc 0 s₀) := by
      rw [uIcc_of_le h0.le]
      exact continuousOn_const.div (by fun_prop) fun s hs => ne s hs.1
    have i2 : IntegrableOn (fun s : ℝ => F δ / (δ + s)) (Ioc 0 s₀) :=
      (intervalIntegrable_iff_integrableOn_Ioc_of_le h0.le).1 c.intervalIntegrable
    have e2 : ∫ s in Ioc 0 s₀, F δ / (δ + s) = F δ * (log (δ + s₀) - log δ) := by
      rw [← intervalIntegral.integral_of_le h0.le]
      have := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := s₀)
        (f := fun s : ℝ => F δ * log (δ + s)) (f' := fun s : ℝ => F δ / (δ + s)) (fun s hs => by
          rw [uIcc_of_le h0.le] at hs
          have h2 : HasDerivAt (fun s : ℝ => δ + (s : ℂ)) 1 s := (ofRealCLM.hasDerivAt (x := s)).const_add δ
          have h3 := (h2.clog_real (Or.inl (by simp only [add_re, ofReal_re]; linarith [hs.1]))).const_mul (F δ)
          simpa [div_eq_mul_inv] using h3) c.intervalIntegrable
      rw [this]; simp only [ofReal_zero, add_zero]; ring
    have e3 : ∫ s in Ioc 0 s₀, F (-(s : ℂ)) / (δ + s) =
        ∫ s in Ioc 0 s₀, (F δ / (δ + s) - dslope F (-(s : ℂ)) δ) := by
      refine setIntegral_congr_fun measurableSet_Ioc fun s hs => ?_
      have n := ne s hs.1.le
      rw [dslope_of_ne _ (fun h => n (by rw [h]; ring)), slope_def_field, sub_neg_eq_add]
      field_simp; ring
    simp only
    rw [e3, integral_sub i2 i1, e2, e1]
    ring

end Complex.CauchyHeine
