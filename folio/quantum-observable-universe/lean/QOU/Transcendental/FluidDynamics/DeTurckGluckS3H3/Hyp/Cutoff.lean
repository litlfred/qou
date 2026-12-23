import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable
import Mathlib.Analysis.SpecialFunctions.SmoothTransition

/-!
# Cutoff functions at the identity of hyperbolic space

`χ n x = θ((n+1)(cosh d - 1) - 1)`. The flux of the gradient of the fundamental solution `-coth d/(4π)` through the shell where `χ n`
varies is `1`.

Archimedean step: T2 an approximate unit from cutoff functions

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- The cutoff as a function of `cosh d`. -/
noncomputable def cu (n : ℕ) (c : ℝ) : ℝ := smoothTransition (((n : ℝ) + 1) * (c - 1) - 1)

/-- Its derivative. -/
noncomputable def cu' (n : ℕ) (c : ℝ) : ℝ := ((n : ℝ) + 1) * deriv smoothTransition (((n : ℝ) + 1) * (c - 1) - 1)

/-- The flux of the gradient of the fundamental solution. -/
noncomputable def flux (x : H3) : ℝ := 1 / (4 * π) * (kq (ch x) * (ch x ^ 2 - 1))

lemma hasDerivAt_cu (n : ℕ) (c : ℝ) : HasDerivAt (cu n) (cu' n c) c := by
  have h1 : HasDerivAt (fun c : ℝ => ((n : ℝ) + 1) * (c - 1) - 1) ((n : ℝ) + 1) c := by
    simpa using (((hasDerivAt_id c).sub_const 1).const_mul ((n : ℝ) + 1)).sub_const 1
  refine ((S3.hasDerivAt_st _).comp c h1).congr_deriv ?_
  rw [cu', mul_comm]

lemma continuous_cu' (n : ℕ) : Continuous (cu' n) :=
  continuous_const.mul (((smoothTransition.contDiff (n := 1)).continuous_deriv le_rfl).comp (by fun_prop))

lemma cu_one (n : ℕ) {c : ℝ} (h : 2 / ((n : ℝ) + 1) < c - 1) : cu n c = 1 ∧ cu' n c = 0 := by
  have hn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rw [div_lt_iff₀ hn] at h
  have : 1 < ((n : ℝ) + 1) * (c - 1) - 1 := by linarith
  exact ⟨smoothTransition.one_of_one_le this.le, by rw [cu', S3.deriv_st_one this, mul_zero]⟩

lemma cu_zero (n : ℕ) {c : ℝ} (h : ((n : ℝ) + 1) * (c - 1) - 1 < 0) : cu n c = 0 ∧ cu' n c = 0 :=
  ⟨smoothTransition.zero_of_nonpos h.le, by rw [cu', S3.deriv_st_neg h, mul_zero]⟩

lemma arg_one_nhds (n : ℕ) : ∀ᶠ x in 𝓝 (1 : H3), ((n : ℝ) + 1) * (ch x - 1) - 1 < 0 := by
  have hc : Continuous fun x : H3 => ((n : ℝ) + 1) * (ch x - 1) - 1 := by have := continuous_ch; fun_prop
  exact hc.continuousAt.eventually_lt continuousAt_const (by rw [ch, dist_self, cosh_zero]; norm_num)

lemma arg_large {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n : ℕ in atTop, 2 / ((n : ℝ) + 1) < δ := by
  obtain ⟨N, hN⟩ := exists_nat_gt (2 / δ)
  filter_upwards [eventually_ge_atTop N] with n hn
  have : 2 / δ < (n : ℝ) + 1 := hN.trans_le (by exact_mod_cast hn.trans (Nat.le_succ n))
  rw [div_lt_iff₀ hδ] at this
  rw [div_lt_iff₀ (by positivity)]; linarith

lemma continuousOn_flux : ContinuousOn flux {1}ᶜ :=
  continuousOn_const.mul (continuousOn_kq.mul ((continuous_ch.pow 2).sub continuous_const).continuousOn)

lemma flux_pos {x : H3} (h : x ≠ 1) : 0 < flux x := by
  have h1 := kq_pos h
  have h2 := one_lt_ch h
  have h3 : 0 < ch x ^ 2 - 1 := by nlinarith
  have := pi_pos
  unfold flux; positivity

lemma flux_eq {x : H3} (h : x ≠ 1) : flux x = 1 / (4 * π * sinh (dist x 1)) := by
  have hs := (sinh_pos_iff.2 (dist_pos.2 h)).ne'
  have := pi_ne_zero
  rw [flux, ← norm_hy_sq, norm_hy, ch, kq_cosh (dist_pos.2 h)]; field_simp

lemma integral_cu_flux (n : ℕ) (hn : 1 ≤ n) : ∫ x, cu' n (ch x) * flux x ∂vol = 1 := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hzero : ∀ c : ℝ, 3 < c → cu n c = 1 ∧ cu' n c = 0 := fun c hc => cu_one n (by
    refine lt_of_le_of_lt ((div_le_iff₀ (by positivity)).2 ?_) (show (1 : ℝ) < c - 1 by linarith); linarith)
  have h2 : 3 < cosh 2 := by
    have h := Real.quadratic_le_exp_of_nonneg (zero_le_one (α := ℝ))
    rw [cosh_eq]
    have e : exp 2 = exp 1 * exp 1 := by rw [← exp_add]; norm_num
    have := exp_pos (-2)
    nlinarith
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have h1 : ∫ x, cu' n (ch x) * flux x ∂vol = ∫ x in Metric.ball 1 2, cu' n (cosh (dist x 1)) * (4 * π * sinh (dist x 1))⁻¹ ∂vol := by
    rw [← setIntegral_eq_integral_of_forall_compl_eq_zero (s := Metric.ball (1 : H3) 2) fun x hx => ?_]
    · refine integral_congr_ae (ae_restrict_of_ae ((ae_ne 1).mono fun x hx => ?_))
      beta_reduce
      rw [flux_eq hx, ch, one_div]
    · rw [mem_ball_iff_ch two_pos, not_lt] at hx
      rw [(hzero _ (h2.trans_le hx)).2, zero_mul]
  let G : ℝ → ℝ := fun r => cu' n (cosh r) * (4 * π * sinh r)⁻¹
  have hG : Measurable G := ((continuous_cu' n).comp continuous_cosh).measurable.mul (by fun_prop)
  have h3 : ∫ x in Metric.ball 1 2, G (dist x 1) ∂vol = ∫ r in Ioo 0 2, cu' n (cosh r) * sinh r := by
    rw [← integral_map (φ := fun x : H3 => dist x 1) hd.aemeasurable hG.aestronglyMeasurable,
      DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) two_pos (fun r h0 _ => vol_ball 1 h0),
      integral_withDensity_eq_integral_toReal_smul (by unfold DeTurckGluck.sphereArea; fun_prop) (Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
    refine setIntegral_congr_fun measurableSet_Ioo fun r hr => ?_
    have hs := (sinh_pos_iff.2 hr.1).ne'
    have := pi_ne_zero
    simp only [G, smul_eq_mul]
    rw [ENNReal.toReal_ofReal (by unfold DeTurckGluck.sphereArea; positivity), DeTurckGluck.sphereArea]
    field_simp
  rw [h1, h3, ← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le two_pos.le,
    intervalIntegral.integral_eq_sub_of_hasDerivAt (f := fun r => cu n (cosh r)) (fun r _ => (hasDerivAt_cu n _).comp r (hasDerivAt_cosh r))
      ((((continuous_cu' n).comp continuous_cosh).mul continuous_sinh).intervalIntegrable _ _), (hzero _ h2).1,
    (cu_zero n (by rw [cosh_zero]; norm_num)).1, sub_zero]

lemma hasFlow_cu (n : ℕ) : HasFlow flow (fun x => cu n (ch x)) fun a x => cu' n (ch x) * hy x a where
  cont := (smoothTransition.continuous.comp (by fun_prop : Continuous fun c : ℝ => ((n : ℝ) + 1) * (c - 1) - 1)).comp continuous_ch
  cont' a := ((continuous_cu' n).comp continuous_ch).mul (continuous_hy_apply a)
  deriv a x := hasDerivAt_comp_ch a (hasDerivAt_cu n _)

lemma hasCompactSupport_cu' (n : ℕ) : HasCompactSupport fun x => cu' n (ch x) := by
  refine HasCompactSupport.intro (isCompact_ch_le (1 + 2 / ((n : ℝ) + 1))) fun x hx => (cu_one n ?_).2
  have : 1 + 2 / ((n : ℝ) + 1) < ch x := not_le.1 hx
  linarith

/-- **The cutoff functions.** -/
theorem isCut : Cut flow vol (fun a x => hy x a) flux (fun n x => cu n (ch x)) fun n x => cu' n (ch x) where
  flow := hasFlow_cu
  zero n := (arg_one_nhds n).mono fun _ h => (cu_zero n h).1
  zero' n := (arg_one_nhds n).mono fun _ h => (cu_zero n h).2
  bound n x := by rw [cu, abs_of_nonneg (smoothTransition.nonneg _)]; exact smoothTransition.le_one _
  one x hx := (arg_large (sub_pos.2 (one_lt_ch hx))).mono fun n h => (cu_one n h).1
  nonneg n x := by
    by_cases hx : x = 1
    · subst hx; rw [(cu_zero n (arg_one_nhds n).self_of_nhds).2, zero_mul]
    · exact mul_nonneg (mul_nonneg (by positivity) (S3.deriv_st_nonneg _)) (flux_pos hx).le
  int n := (continuous_cut ((continuous_cu' n).comp continuous_ch) ((arg_one_nhds n).mono fun _ h => (cu_zero n h).2)
    continuousOn_flux).integrable_of_hasCompactSupport (hasCompactSupport_cu' n).mul_right
  lim := tendsto_const_nhds.congr' ((eventually_ge_atTop 1).mono fun n hn => (integral_cu_flux n hn).symm)
  shrink U hU := by
    obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.1 hU
    filter_upwards [arg_large (sub_pos.2 (one_lt_cosh.2 hε.ne'))] with n hn x hx
    refine (cu_one n (hn.trans_le ?_)).2
    have := fun h' => hx (h ((mem_ball_iff_ch hε).2 h'))
    linarith [not_lt.1 this]
  crit a x h := by
    by_cases hx : x = 1
    · subst hx; fin_cases a <;> simp [hy, one_z, one_t]
    · exact absurd h (flux_pos hx).ne'

end QOU.FluidDynamics.H3
