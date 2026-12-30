import QOU.Core.UpperHalfPlaneRays
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingContinuousOnRay
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingDerivBound
import QOU.Transcendental.MathlibExt.UpperPrimitive.DecayingIntegrableOnRay
import QOU.Transcendental.MathlibExt.UpperPrimitive.IsOpenUpper
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# `∫_z^{i∞} h` is a primitive of `-h`

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 Decaying.hasDerivAt_prim
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {h : ℂ → ℂ}

/-- `∫_z^{i∞} h(τ) dτ`, along the vertical ray. -/
noncomputable def prim (h : ℂ → ℂ) (z : ℂ) : ℂ := ∫ t in Ioi (0 : ℝ), h (z + t * I) * I

/-- **`∫_z^{i∞} h` is a primitive of `-h`.** -/
theorem Decaying.hasDerivAt_prim (H : Decaying h) {z : ℂ} (hz : 0 < z.im) :
    HasDerivAt (prim h) (-h z) z := by
  obtain ⟨C, hC0, hC⟩ := H.deriv_bound (|z.re| + z.im / 2) (half_pos hz)
  have hball : ∀ w ∈ Metric.ball z (z.im / 2), |w.re| ≤ |z.re| + z.im / 2 ∧ z.im / 2 ≤ w.im := by
    intro w hw
    rw [Metric.mem_ball, dist_eq] at hw
    have h1 := (abs_re_le_norm (w - z)).trans hw.le
    have h2 := (abs_im_le_norm (w - z)).trans hw.le
    rw [sub_re] at h1; rw [sub_im, abs_le] at h2
    refine ⟨?_, by linarith [h2.1]⟩
    calc |w.re| = |z.re + (w.re - z.re)| := by ring_nf
      _ ≤ |z.re| + |w.re - z.re| := abs_add_le _ _
      _ ≤ _ := by linarith
  have hdiff : ∀ w : ℂ, 0 < w.im → HasDerivAt h (deriv h w) w := fun w hw =>
    (H.diff.differentiableAt (isOpen_upper.mem_nhds hw)).hasDerivAt
  have key := (hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict (Ioi (0 : ℝ)))
    (F := fun w t => h (w + t * I) * I) (F' := fun w t => deriv h (w + t * I) * I)
    (bound := fun t => C * Real.exp (-1 * t)) (x₀ := z) (s := Metric.ball z (z.im / 2))
    (Metric.ball_mem_nhds z (half_pos hz))
    (by
      filter_upwards [Metric.ball_mem_nhds z (half_pos hz)] with w hw
      have hw' : 0 < w.im := by linarith [(hball w hw).2]
      exact ((((H.continuousOn_ray hw').mono Ioi_subset_Ici_self).mul
        continuousOn_const).aestronglyMeasurable measurableSet_Ioi))
    ((H.integrableOn_ray hz).mul_const I)
    (by
      have hd : ContinuousOn (deriv h) {w | 0 < w.im} :=
        (H.diff.deriv isOpen_upper).continuousOn
      refine ContinuousOn.aestronglyMeasurable (ContinuousOn.mul (hd.comp (by fun_prop)
        fun t (ht : 0 < t) => ?_) continuousOn_const) measurableSet_Ioi
      simp only [mem_setOf_eq, im_add]; linarith)
    (by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with t (ht : 0 < t) w hw
      obtain ⟨h1, h2⟩ := hball w hw
      rw [norm_mul, norm_I, mul_one]
      refine (hC (w + t * I) (by rwa [re_add]) (by rw [im_add]; linarith)).trans ?_
      gcongr
      rw [im_add]; linarith)
    ((exp_neg_integrableOn_Ioi 0 one_pos).const_mul C)
    (by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with t (ht : 0 < t) w hw
      have h2 := (hball w hw).2
      have : HasDerivAt h (deriv h (w + t * I)) (w + t * I) :=
        hdiff _ (by rw [im_add]; linarith)
      exact (this.comp_add_const w (t * I)).mul_const I)).2
  have hval : ∫ t in Ioi (0 : ℝ), deriv h (z + t * I) * I = -h z := by
    obtain ⟨M, hM0, hM⟩ := H.bound |z.re| hz
    have hlim : Tendsto (fun t : ℝ => h (z + t * I)) atTop (𝓝 0) := by
      refine squeeze_zero_norm' (a := fun t : ℝ => M * Real.exp (-t)) ?_ ?_
      · filter_upwards [eventually_ge_atTop 0] with t ht
        refine (hM (z + t * I) (by rw [re_add]) (by rw [im_add]; linarith)).trans ?_
        gcongr
        rw [im_add]; linarith
      · simpa using (Real.tendsto_exp_neg_atTop_nhds_zero).const_mul M
    have hd : ∀ t ∈ Ici (0 : ℝ), HasDerivAt (fun t : ℝ => h (z + t * I))
        (deriv h (z + t * I) * I) t := fun t (ht : 0 ≤ t) => by
      have h1 : HasDerivAt (fun t : ℝ => z + (t : ℂ) * I) I t := by
        simpa using ((ofRealCLM.hasDerivAt (x := t)).mul_const I).const_add z
      exact (hdiff _ (by rw [im_add]; linarith)).comp t h1
    have hint : IntegrableOn (fun t : ℝ => deriv h (z + t * I) * I) (Ioi 0) := by
      refine Integrable.mono' ((exp_neg_integrableOn_Ioi 0 one_pos).const_mul C) ?_ ?_
      · have hd : ContinuousOn (deriv h) {w | 0 < w.im} :=
          (H.diff.deriv isOpen_upper).continuousOn
        refine ContinuousOn.aestronglyMeasurable (ContinuousOn.mul (hd.comp (by fun_prop)
          fun t (ht : 0 < t) => ?_) continuousOn_const) measurableSet_Ioi
        simp only [mem_setOf_eq, im_add]; linarith
      · filter_upwards [ae_restrict_mem measurableSet_Ioi] with t (ht : 0 < t)
        rw [norm_mul, norm_I, mul_one]
        refine (hC (z + t * I) (by rw [re_add]; linarith) (by rw [im_add]; linarith)).trans ?_
        gcongr
        rw [im_add]; linarith
    rw [integral_Ioi_of_hasDerivAt_of_tendsto' hd hint hlim]
    simp
  rwa [hval] at key

end UpperPrimitive
