import QOU.Transcendental.MathlibExt.KhesinClosed.WindingBound.IntegrableOnInBall

/-!
# A bound for the winding number: `flat_lift_bound`

One step towards `windingNo_bound`; see `WindingBound.lean`.

Archimedean step: T2 flat_lift_bound
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
open QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]

section bound

variable {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {η : ℝ → R3}
  (hη : ClosedCurve 1 η) {a : ℝ → M} (ha : PiecewiseC1 I a 1)
  (hd : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, a s ≠ k.symm (η t))
include hk hη ha hd
variable {ρ B R : ℝ} (hρ : ∀ t ∈ Icc (0 : ℝ) 1, nrm (η t) ≤ ρ) (hB0 : 0 ≤ B)
  (hB : ∀ᵐ t ∂volume.restrict (Ioc 0 1), nrm (deriv η t) ≤ B) (hR : ρ + B < R)
include hρ hB0 hB hR

/-- **The flat angle along a curve.** -/
theorem flat_lift_bound {θ : ℝ → ℝ} (hθ : ContinuousOn θ (Icc 0 1))
    (hl : ∀ s ∈ Icc (0 : ℝ) 1, circleMap k 1 η (a s) = Circle.exp (θ s)) :
    |flat (θ 1) - flat (θ 0)| ≤ 8 * Real.pi *
      ∫ s in inBall k R a, |lineDens 1 (fun t => k (a t)) η s| := by
  have hac := continuousOn_of_piecewise ha
  have hint := integrableOn_inBall hk hη ha hd R
  have hms := measurableSet_inBall k R hac
  let f : ℝ → ℝ := lineDens 1 (fun t => k (a t)) η
  let g : ℝ → ℝ := (inBall k R a).indicator fun s => 8 * Real.pi * |f s|
  have hg : Integrable g := IntegrableOn.integrable_indicator (hint.abs.const_mul (8 * Real.pi)) hms
  have hflat : Continuous flat := continuous_iff_continuousAt.2 fun x =>
    (hasDerivAt_flat x).continuousAt
  have key := abs_sub_le_of_local (h := fun s => flat (θ s)) (g := g)
    (hflat.comp_continuousOn hθ) hg.intervalIntegrable
    (fun s => indicator_nonneg (fun s _ =>
      mul_nonneg (mul_nonneg (by norm_num) Real.pi_pos.le) (abs_nonneg _)) s) fun s hs => ?_
  · refine key.trans (le_of_eq ?_)
    rw [intervalIntegral.integral_of_le zero_le_one, ← integral_Icc_eq_integral_Ioc,
      setIntegral_indicator hms, inter_eq_right.2 fun s hs => hs.1, integral_const_mul]
  by_cases hsB : s ∈ inBall k R a
  · obtain ⟨u, v, h3, h4, h5, h6, h7⟩ := circleMap_along hk hη ha hd hs hsB.2.1
    have hopen : ∀ᶠ t in 𝓝[Icc 0 1] s, t ∈ inBall k R a := by
      have h1 : IsOpen (k.source ∩ k ⁻¹' {z | nrm z < R}) :=
        k.isOpen_inter_preimage (isOpen_lt continuous_nrm continuous_const)
      filter_upwards [(hac s hs).preimage_mem_nhdsWithin (h1.mem_nhds hsB.2), self_mem_nhdsWithin]
        with t ht htI using ⟨htI, ht⟩
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhdsWithin_iff.1 (hopen.and h7)
    have hθs := (hθ s hs).eventually (Metric.ball_mem_nhds (θ s) one_pos)
    -- the primitive of the density is continuous at `s`
    have huv : s ∈ Icc u v := mem_of_mem_nhdsWithin hs h3
    have hprim : ContinuousWithinAt (fun t => ∫ r in s..t, 2 * Real.pi * f r) (Icc 0 1) s := by
      have h8 := intervalIntegral.continuousOn_primitive_interval' (a := s)
        (h6.const_mul (2 * Real.pi)) (by rw [uIcc_of_le (huv.1.trans huv.2)]; exact huv)
      rw [uIcc_of_le (huv.1.trans huv.2)] at h8
      exact (h8 s huv).mono_of_mem_nhdsWithin h3
    have hsm := hprim.eventually (Metric.ball_mem_nhds _ one_pos)
    filter_upwards [hθs, hsm, self_mem_nhdsWithin,
      inter_mem_nhdsWithin (Icc 0 1) (Metric.ball_mem_nhds s hε)] with t h8 h9 htI h10
    have h11 := (hball ⟨h10.2, h10.1⟩).2
    rw [hl t htI, hl s hs, ← Circle.exp_add] at h11
    obtain ⟨n, hn⟩ := Circle.exp_eq_exp.1 h11.2
    have h12 : θ t - θ s = ∫ r in s..t, 2 * Real.pi * f r := by
      rw [Real.dist_eq] at h8 h9
      rw [intervalIntegral.integral_same, sub_zero] at h9
      have h13 : |(n : ℝ) * (2 * Real.pi)| < 2 := by
        have h14 : (n : ℝ) * (2 * Real.pi) = (θ t - θ s) - ∫ r in s..t, 2 * Real.pi * f r := by
          change θ t = θ s + (∫ r in s..t, 2 * Real.pi * f r) + _ at hn
          linarith
        rw [h14]
        exact (abs_sub _ _).trans_lt (by linarith)
      have h15 : n = 0 := by
        by_contra h16
        have h17 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs h16
        rw [abs_mul, abs_of_pos Real.two_pi_pos] at h13
        nlinarith [Real.pi_gt_three]
      rw [h15] at hn
      change θ t = θ s + (∫ r in s..t, 2 * Real.pi * f r) + _ at hn
      push_cast at hn
      linarith
    refine (abs_flat_sub_le _ _).trans ?_
    rw [h12, intervalIntegral.abs_integral_eq_abs_integral_uIoc,
      intervalIntegral.abs_integral_eq_abs_integral_uIoc (fun u => g u)]
    have hsub : uIoc s t ⊆ inBall k R a := fun r hr => by
      refine (hball ⟨?_, ?_⟩).1
      · exact (convex_ball s ε).ordConnected.uIcc_subset (Metric.mem_ball_self hε) h10.2
          (uIoc_subset_uIcc hr)
      · exact ordConnected_Icc.uIcc_subset hs htI (uIoc_subset_uIcc hr)
    have h18 : ∫ r in uIoc s t, g r = ∫ r in uIoc s t, 8 * Real.pi * |f r| :=
      setIntegral_congr_fun measurableSet_uIoc fun r hr => indicator_of_mem (hsub hr) _
    rw [h18, abs_of_nonneg (a := ∫ r in uIoc s t, 8 * Real.pi * |f r|) (integral_nonneg fun r =>
      mul_nonneg (mul_nonneg (by norm_num) Real.pi_pos.le) (abs_nonneg _))]
    have h19 : |∫ r in uIoc s t, f r| ≤ ∫ r in uIoc s t, |f r| := abs_integral_le_integral_abs
    rw [integral_const_mul, integral_const_mul, abs_mul, abs_of_pos Real.two_pi_pos]
    have h20 := mul_le_mul_of_nonneg_left h19 Real.two_pi_pos.le
    linarith
  · have h1 : 0 < Real.cos (θ s) := by
      have h2 := circleMap_far (k := k) hη hρ hB0 hB hR (x := a s) fun h => by
        by_contra h3; exact hsB ⟨hs, h, not_le.1 h3⟩
      rwa [hl s hs, Circle.coe_exp, Complex.exp_ofReal_mul_I_re] at h2
    filter_upwards [eventually_flat_eq (hθ s hs) h1] with t ht
    rw [ht, sub_self, abs_zero]
    exact abs_nonneg _

end bound

end

end MathlibExt.KhesinClosed
