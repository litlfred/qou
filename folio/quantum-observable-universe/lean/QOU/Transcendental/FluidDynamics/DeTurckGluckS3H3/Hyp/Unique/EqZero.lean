import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.ContinuousCv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.ContinuousCvPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.CvBound
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.CvEventually
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.DivStress
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.GchPrimeEqFr
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.GchSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.HasDerivAtCv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.HasFlowStress
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.HyEqFr
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.IntegralDiv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique.VolIsOpenPos

/-!
# Fields of finite energy without divergence and curl on `H³` are zero: `eq_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Unique`.

Archimedean step: T3 `eq_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {W : H3 → T3}

/-- **A field of finite energy without divergence and curl is zero.** -/
theorem eq_zero (h : CDiff 1 W) (h2 : MemLp W 2 vol) (hd : ∀ x, div W x = 0) (hc : ∀ x, curl W x = 0) (y : H3) : W y = 0 := by
  have hc0 : ∀ x : H3, ch x ≠ 0 := fun x => (ch_pos x).ne'
  have cW := h.continuous
  have cN := continuous_gch
  have cc := continuous_ch
  have hi : Integrable (fun x => ‖W x‖ ^ 2) vol := h2.norm.integrable_sq
  -- the identity for each cutoff
  have key : ∀ n : ℕ, ∫ x, cv n (ch x) * (((inner ℝ (W x) (gch x) : ℝ) ^ 2 + ‖W x‖ ^ 2 / 2) / ch x ^ 2) ∂vol =
      ∫ x, cv' n (ch x) / ch x * ((inner ℝ (W x) (gch x) : ℝ) ^ 2 - ‖W x‖ ^ 2 / 2 * (ch x ^ 2 - 1)) ∂vol := fun n => by
    have hψ : ∀ c, 1 ≤ c → HasDerivAt (fun c => cv n c / c) (cv' n c / c - cv n c / c ^ 2) c := fun c hc => by
      have h0 : c ≠ 0 := by positivity
      refine ((hasDerivAt_cv n c).div (hasDerivAt_id c) h0).congr_deriv ?_
      simp only [id]; field_simp
    have c1 : Continuous fun x : H3 => cv n (ch x) := (continuous_cv n).comp cc
    have c2 : Continuous fun x : H3 => cv' n (ch x) := (continuous_cv' n).comp cc
    have hf := hasFlow_stress h hψ (c1.div cc hc0) ((c2.div cc hc0).sub (c1.div (cc.pow 2) fun x => pow_ne_zero 2 (hc0 x)))
    have hz : ∀ x : H3, x ∉ {x : H3 | ch x ≤ 2 * ((n : ℝ) + 1)} → cv n (ch x) = 0 := fun x hx => by
      have h : 2 ≤ ch x / ((n : ℝ) + 1) := (le_div_iff₀ (by positivity)).2 (not_le.1 hx).le
      exact smoothTransition.zero_of_nonpos (by linarith)
    have hz' : ∀ x : H3, x ∉ {x : H3 | ch x ≤ 2 * ((n : ℝ) + 1)} → cv' n (ch x) = 0 := fun x hx => by
      have : 2 - ch x / ((n : ℝ) + 1) < 0 := by
        have : 2 < ch x / ((n : ℝ) + 1) := (lt_div_iff₀ (by positivity)).2 (not_le.1 hx)
        linarith
      rw [cv', S3.deriv_st_neg this, zero_div, neg_zero]
    have hs : HasCompactSupport fun x : H3 => (cv n (ch x) / ch x) • stress W x :=
      HasCompactSupport.intro (isCompact_ch_le (2 * ((n : ℝ) + 1))) fun x hx => by rw [hz x hx, zero_div, zero_smul]
    have k := integral_div (u := fun b x => ((cv' n (ch x) / ch x - cv n (ch x) / ch x ^ 2) * gch x b) • stress W x +
      (cv n (ch x) / ch x) • stress' W x (D W x (bas b)) (gchD b x)) (by
        convert hf using 3 with a x
        rw [hy_eq_fr a x, gch'_eq_fr a x, D_eq_sum W x (fr a x)]
        refine PiLp.ext fun i => ?_
        simp only [stress', inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul]
        ring) hs
    rw [← sub_eq_zero, ← integral_sub, ← neg_eq_zero, ← integral_neg, ← k]
    · refine integral_congr_ae (Eventually.of_forall fun x => ?_)
      have := div_stress (W₀ := W x) (N := gch x) (w := fun a => D W x (bas a)) (c := ch x) (p := cv n (ch x) / ch x)
        (p' := cv' n (ch x) / ch x - cv n (ch x) / ch x ^ 2) (gch_sq x) (by rw [← div_eq, hd]) (by rw [← curl_eq, hc])
      beta_reduce
      simp only [stress, stress', gchD]
      rw [this, real_inner_self_eq_norm_sq]
      have := hc0 x
      field_simp
      ring
    · refine Continuous.integrable_of_hasCompactSupport ?_ (HasCompactSupport.intro (isCompact_ch_le (2 * ((n : ℝ) + 1))) fun x hx => by
        rw [hz x hx, zero_mul])
      exact c1.mul ((((cW.inner cN).pow 2).add ((cW.norm.pow 2).div_const 2)).div (cc.pow 2) fun x => pow_ne_zero 2 (hc0 x))
    · refine Continuous.integrable_of_hasCompactSupport ?_ (HasCompactSupport.intro (isCompact_ch_le (2 * ((n : ℝ) + 1))) fun x hx => by
        rw [hz' x hx, zero_div, zero_mul])
      exact (c2.div cc hc0).mul (((cW.inner cN).pow 2).sub (((cW.norm.pow 2).div_const 2).mul ((cc.pow 2).sub continuous_const)))
  have hCS : ∀ x, (inner ℝ (W x) (gch x) : ℝ) ^ 2 ≤ ‖W x‖ ^ 2 * (ch x ^ 2 - 1) := fun x => by
    rw [← norm_hy_sq, ← norm_gch, ← mul_pow, ← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (abs_real_inner_le_norm _ _) 2
  have cL : Continuous fun x => ((inner ℝ (W x) (gch x) : ℝ) ^ 2 + ‖W x‖ ^ 2 / 2) / ch x ^ 2 :=
    (((cW.inner cN).pow 2).add ((cW.norm.pow 2).div_const 2)).div (cc.pow 2) fun x => pow_ne_zero 2 (hc0 x)
  have bL : ∀ x, ((inner ℝ (W x) (gch x) : ℝ) ^ 2 + ‖W x‖ ^ 2 / 2) / ch x ^ 2 ≤ ‖W x‖ ^ 2 := fun x => by
    rw [div_le_iff₀ (pow_pos (ch_pos x) 2)]; nlinarith [hCS x, sq_nonneg ‖W x‖]
  have pL : ∀ x, 0 ≤ ((inner ℝ (W x) (gch x) : ℝ) ^ 2 + ‖W x‖ ^ 2 / 2) / ch x ^ 2 := fun x => by positivity
  have L1 : Tendsto (fun n : ℕ => ∫ x, cv n (ch x) * (((inner ℝ (W x) (gch x) : ℝ) ^ 2 + ‖W x‖ ^ 2 / 2) / ch x ^ 2) ∂vol) atTop
      (𝓝 (∫ x, ((inner ℝ (W x) (gch x) : ℝ) ^ 2 + ‖W x‖ ^ 2 / 2) / ch x ^ 2 ∂vol)) := by
    refine tendsto_integral_of_dominated_convergence _ (fun n => (((continuous_cv n).comp cc).mul cL).aestronglyMeasurable) hi
      (fun n => Eventually.of_forall fun x => ?_) (Eventually.of_forall fun x => ?_)
    · rw [norm_mul, Real.norm_of_nonneg (pL x), cv, Real.norm_of_nonneg (smoothTransition.nonneg _)]
      exact (mul_le_of_le_one_left (pL x) (smoothTransition.le_one _)).trans (bL x)
    · exact tendsto_const_nhds.congr' ((cv_eventually (ch x)).mono fun n hn => by beta_reduce; rw [hn.1, one_mul])
  obtain ⟨K, hK⟩ := cv_bound
  have L2 : Tendsto (fun n : ℕ => ∫ x, cv' n (ch x) / ch x * ((inner ℝ (W x) (gch x) : ℝ) ^ 2 - ‖W x‖ ^ 2 / 2 * (ch x ^ 2 - 1)) ∂vol) atTop
      (𝓝 (∫ _, (0 : ℝ) ∂vol)) := by
    refine tendsto_integral_of_dominated_convergence (fun x => K * ‖W x‖ ^ 2) (fun n => ?_) (hi.const_mul K)
      (fun n => Eventually.of_forall fun x => ?_) (Eventually.of_forall fun x => ?_)
    · exact ((((continuous_cv' n).comp cc).div cc hc0).mul (((cW.inner cN).pow 2).sub
        (((cW.norm.pow 2).div_const 2).mul ((cc.pow 2).sub continuous_const)))).aestronglyMeasurable
    · have hp := ch_pos x
      have h1 : |(inner ℝ (W x) (gch x) : ℝ) ^ 2 - ‖W x‖ ^ 2 / 2 * (ch x ^ 2 - 1)| ≤ ‖W x‖ ^ 2 * ch x ^ 2 := by
        rw [abs_le]; constructor <;> nlinarith [hCS x, sq_nonneg ‖W x‖, sq_nonneg (inner ℝ (W x) (gch x) : ℝ), sq_nonneg (‖W x‖ * ch x)]
      rw [norm_mul, Real.norm_eq_abs, Real.norm_eq_abs, abs_div, abs_of_pos hp]
      calc _ ≤ |cv' n (ch x)| / ch x * (‖W x‖ ^ 2 * ch x ^ 2) := by gcongr
        _ = |cv' n (ch x)| * ch x * ‖W x‖ ^ 2 := by field_simp
        _ ≤ _ := mul_le_mul_of_nonneg_right (hK n _ hp.le) (sq_nonneg _)
    · exact tendsto_const_nhds.congr' ((cv_eventually (ch x)).mono fun n hn => by beta_reduce; rw [hn.2, zero_div, zero_mul])
  have k1 := tendsto_nhds_unique L1 (by simpa only [key] using L2)
  rw [integral_zero] at k1
  haveI := vol_isOpenPos
  have k2 := (integral_eq_zero_iff_of_nonneg pL (hi.mono' cL.aestronglyMeasurable (Eventually.of_forall fun x => by
    rw [Real.norm_of_nonneg (pL x)]; exact bL x))).1 k1
  have k3 : ((inner ℝ (W y) (gch y) : ℝ) ^ 2 + ‖W y‖ ^ 2 / 2) / ch y ^ 2 = 0 := congrFun ((cL.ae_eq_iff_eq vol continuous_const).1 k2) y
  rw [div_eq_zero_iff, or_iff_left (pow_ne_zero 2 (hc0 y))] at k3
  have k4 : ‖W y‖ ^ 2 = 0 := by nlinarith [sq_nonneg (inner ℝ (W y) (gch y) : ℝ), sq_nonneg ‖W y‖]
  exact norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 k4)

end QOU.FluidDynamics.H3
