import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic

/-!
# Fields of finite energy without divergence and curl on `H³` are zero

Let `c = cosh d(·, 1)`, so that `∇∇c = c g`. If `div W = 0` and `curl W = 0`, the stress tensor `W ⊗ W - |W|² g/2` has no divergence, so
`div(ψ(c) (⟨W, ∇c⟩ W - |W|²/2 ∇c)) = ψ'(c) (⟨W, ∇c⟩² - |W|² |∇c|²/2) - ψ(c) c |W|²/2`. With `ψ = χ/c` and cutoffs `χ` that are `1` on
larger and larger balls this gives `∫ (⟨W, ∇c⟩² + |W|²/2)/c² = 0`.

Archimedean step: T3 uniqueness of the magnetic field on `H³`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The integral of a divergence is zero.** -/
theorem integral_div {U : H3 → T3} {u : Fin 3 → H3 → T3}
    (hU : HasFlow flow U fun a x => fr a x 0 • u 0 x + fr a x 1 • u 1 x + fr a x 2 • u 2 x) (hs : HasCompactSupport U) :
    ∫ x, (∑ a, u a x a - 2 * U x 2) ∂vol = 0 := by
  have hf : ∀ a, HasFlow (fun _ : Unit => flow a) (fun x => rot x (U x) a)
      fun _ x => rot' a x (U x) (fr a x 0 • u 0 x + fr a x 1 • u 1 x + fr a x 2 • u 2 x) a := fun a =>
    ⟨continuous_coord (continuous_rot hU.cont) a, fun _ => continuous_coord (continuous_rot' hU.cont (hU.cont' a) a) a, fun _ x => by
        have := hasDerivAt_coord' (hasDerivAt_rot a x (hU.deriv a x)) a
        simpa only [flow_zero] using this⟩
  have hfl : ∀ a, Flows fun _ : Unit => flow a := fun a => ⟨fun _ => flows.add a, fun _ => flows.cont a⟩
  have hsr : ∀ a, HasCompactSupport fun x => rot x (U x) a := fun a => supp_of hs fun x hx => by
    rw [hx]; fin_cases a <;> simp [rot]
  have h0 := fun a => integral_flow (μ := vol) (hfl a) (hf a) (hsr a) ()
  have h1 : ∫ x, ∑ a, rot' a x (U x) (fr a x 0 • u 0 x + fr a x 1 • u 1 x + fr a x 2 • u 2 x) a ∂vol = 0 :=
    (integral_finset_sum _ fun a _ => ((hf a).cont' ()).integrable_of_hasCompactSupport ((hf a).hasCompactSupport (hfl a) (hsr a) ())).trans
      (Finset.sum_eq_zero fun a _ => h0 a)
  rw [← h1]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  beta_reduce
  rw [sum_rot, sum_rot_conj x fun a => u a x]

/-- The derivative of `gch` along the frame vectors. -/
noncomputable def gchD (b : Fin 3) (x : H3) : T3 := ch x • bas b - gch x b • e + gch x 2 • bas b

lemma hy_eq_fr (a : Fin 3) (x : H3) : hy x a = fr a x 0 * gch x 0 + fr a x 1 * gch x 1 + fr a x 2 * gch x 2 := by
  have h2 := t_mul x
  have h3 := ch_sq x
  simp only [fr, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  fin_cases a <;> simp <;> grind

lemma gch'_eq_fr (a : Fin 3) (x : H3) : gch' a x = fr a x 0 • gchD 0 x + fr a x 1 • gchD 1 x + fr a x 2 • gchD 2 x := by
  have h2 := t_mul x
  have h3 := ch_sq x
  refine PiLp.ext fun i => ?_
  simp only [fr, gch, gch', gchD, hy', e, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, bas_apply]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  fin_cases a <;> fin_cases i <;> simp <;> grind

/-- `|∇c|² = c² - 1`. -/
lemma gch_sq (x : H3) : gch x 0 * gch x 0 + gch x 1 * gch x 1 + gch x 2 * gch x 2 = ch x ^ 2 - 1 := by
  rw [← inner3, real_inner_self_eq_norm_sq, norm_gch, norm_hy_sq]

variable {W : H3 → T3}

/-- The stress tensor applied to `∇c`. -/
noncomputable def stress (W : H3 → T3) (x : H3) : T3 := (inner ℝ (W x) (gch x) : ℝ) • W x - ((inner ℝ (W x) (W x) : ℝ) / 2) • gch x

/-- Its derivatives, where `w` and `n` are those of `W` and `∇c`. -/
noncomputable def stress' (W : H3 → T3) (x : H3) (w n : T3) : T3 :=
  (inner ℝ (W x) n + inner ℝ w (gch x) : ℝ) • W x + (inner ℝ (W x) (gch x) : ℝ) • w - (inner ℝ (W x) w : ℝ) • gch x
    - ((inner ℝ (W x) (W x) : ℝ) / 2) • n

lemma hasFlow_stress (h : CDiff 1 W) {ψ ψ' : ℝ → ℝ} (hψ : ∀ c, 1 ≤ c → HasDerivAt ψ (ψ' c) c) (cψ : Continuous fun x : H3 => ψ (ch x))
    (cψ' : Continuous fun x : H3 => ψ' (ch x)) :
    HasFlow flow (fun x => ψ (ch x) • stress W x) fun a x => (ψ' (ch x) * hy x a) • stress W x +
      ψ (ch x) • stress' W x (D W x (fr a x)) (gch' a x) := by
  have hW : HasFlow flow W fun a x => D W x (fr a x) := by simpa only [one_mul] using h.hasFlow 1
  have c1 := hW.cont
  have c2 := continuous_gch
  have c3 : Continuous (stress W) := ((c1.inner c2).smul c1).sub (((c1.inner c1).div_const 2).smul c2)
  refine ⟨cψ.smul c3, fun a => ?_, fun a x => ?_⟩
  · have c4 := hW.cont' a
    have c5 := continuous_gch' a
    exact ((cψ'.mul (continuous_hy_apply a)).smul c3).add (cψ.smul (((((c1.inner c5).add (c4.inner c2)).smul c1).add
      ((c1.inner c2).smul c4)).sub ((c1.inner c4).smul c2) |>.sub (((c1.inner c1).div_const 2).smul c5)))
  · have d1 := hW.deriv a x
    have d2 := hasDerivAt_gch a x
    have d3 := ((d1.inner ℝ d2).smul d1).sub (((d1.inner ℝ d1).div_const 2).smul d2)
    refine ((hasDerivAt_comp_ch a (hψ _ (one_le_ch x))).smul d3).congr_deriv ?_
    simp only [flow_zero, Pi.sub_apply, Pi.smul_apply', stress, stress', real_inner_comm (W x) (D W x (fr a x))]
    module

/-- **The divergence of the stress tensor applied to `ψ(c) ∇c`.** -/
lemma div_stress {W₀ N : T3} {w : Fin 3 → T3} {c p p' : ℝ} (hN : N 0 * N 0 + N 1 * N 1 + N 2 * N 2 = c ^ 2 - 1)
    (hd : ∑ a, w a a - 2 * W₀ 2 = 0) (hc : ∑ a, cross (bas a) (w a) + cross W₀ e = 0) :
    ∑ a, (((p' * N a) • ((inner ℝ W₀ N : ℝ) • W₀ - ((inner ℝ W₀ W₀ : ℝ) / 2) • N) +
        p • ((inner ℝ W₀ (c • bas a - N a • e + N 2 • bas a) + inner ℝ (w a) N : ℝ) • W₀ + (inner ℝ W₀ N : ℝ) • w a
          - (inner ℝ W₀ (w a) : ℝ) • N - ((inner ℝ W₀ W₀ : ℝ) / 2) • (c • bas a - N a • e + N 2 • bas a)) : T3) a) -
      2 * (p • ((inner ℝ W₀ N : ℝ) • W₀ - ((inner ℝ W₀ W₀ : ℝ) / 2) • N) : T3) 2 =
    p' * ((inner ℝ W₀ N : ℝ) ^ 2 - inner ℝ W₀ W₀ / 2 * (c ^ 2 - 1)) - p * c / 2 * inner ℝ W₀ W₀ := by
  have c0 := congrArg (fun v : T3 => v 0) hc
  have c1 := congrArg (fun v : T3 => v 1) hc
  have c2 := congrArg (fun v : T3 => v 2) hc
  rw [← hN]
  simp only [Fin.sum_univ_three, inner3, PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul, cross_apply3, bas_apply, e,
    PiLp.zero_apply] at *
  simp at *
  generalize w 0 = w0 at *
  generalize w 1 = w1 at *
  generalize w 2 = w2 at *
  grind

lemma vol_isOpenPos : vol.IsOpenPosMeasure := isOpenPosMeasure_of_mulLeftInvariant_of_compact _ (isCompact_ch_le (cosh 1)) (by
  have h1 : Metric.ball (1 : H3) 1 ⊆ {x | ch x ≤ cosh 1} := fun x hx => ((mem_ball_iff_ch one_pos).1 hx).le
  refine fun h => ?_
  have h2 := measure_mono_null h1 h
  rw [vol_ball 1 one_pos, ENNReal.ofReal_eq_zero] at h2
  have h3 : (1 : ℝ) < sinh 1 := self_lt_sinh_iff.2 one_pos
  have h4 := one_le_cosh 1
  have h5 : 0 < sinh 1 * cosh 1 - 1 := by nlinarith
  exact absurd h2 (not_le.2 (by positivity)))

/-- The cutoffs of large balls. -/
noncomputable def cv (n : ℕ) (c : ℝ) : ℝ := smoothTransition (2 - c / (n + 1))

noncomputable def cv' (n : ℕ) (c : ℝ) : ℝ := -(deriv smoothTransition (2 - c / (n + 1)) / (n + 1))

lemma hasDerivAt_cv (n : ℕ) (c : ℝ) : HasDerivAt (cv n) (cv' n c) c := by
  have h1 : HasDerivAt (fun c : ℝ => 2 - c / ((n : ℝ) + 1)) (-(1 / ((n : ℝ) + 1))) c := ((hasDerivAt_id c).div_const _).const_sub 2
  refine ((S3.hasDerivAt_st _).comp c h1).congr_deriv ?_
  rw [cv']; ring

lemma continuous_cv (n : ℕ) : Continuous (cv n) := S3.smooth_st.continuous.comp (by fun_prop)

lemma continuous_cv' (n : ℕ) : Continuous (cv' n) :=
  (((S3.smooth_st.continuous_deriv le_rfl).comp (by fun_prop)).div_const _).neg

lemma cv_eventually (c : ℝ) : ∀ᶠ n : ℕ in atTop, cv n c = 1 ∧ cv' n c = 0 := by
  filter_upwards [tendsto_natCast_atTop_atTop.eventually_gt_atTop c] with n hn
  have h : 1 < 2 - c / ((n : ℝ) + 1) := by
    have : c / ((n : ℝ) + 1) < 1 := (div_lt_one (by positivity)).2 (by linarith)
    linarith
  exact ⟨smoothTransition.one_of_one_le h.le, by rw [cv', S3.deriv_st_one h, zero_div, neg_zero]⟩

lemma cv_bound : ∃ K, ∀ (n : ℕ) (c : ℝ), 0 ≤ c → |cv' n c| * c ≤ K := by
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (s := Icc (0 : ℝ) 1) (S3.smooth_st.continuous_deriv le_rfl).continuousOn
  have hK0 : 0 ≤ K := (norm_nonneg _).trans (hK 0 (by simp))
  refine ⟨2 * K, fun n c hc => ?_⟩
  have hn : (0 : ℝ) < n + 1 := by positivity
  by_cases h : 2 - c / ((n : ℝ) + 1) ∈ Icc (0 : ℝ) 1
  · have h1 := hK _ h
    have h2 : c / ((n : ℝ) + 1) ≤ 2 := by linarith [h.1]
    rw [cv', abs_neg, abs_div, abs_of_pos hn, div_mul_eq_mul_div, mul_div_assoc, ← Real.norm_eq_abs]
    calc _ ≤ K * 2 := mul_le_mul h1 h2 (by positivity) hK0
      _ = _ := mul_comm _ _
  · have : deriv smoothTransition (2 - c / ((n : ℝ) + 1)) = 0 := by
      rw [mem_Icc, not_and_or, not_le, not_le] at h
      exact h.elim S3.deriv_st_neg S3.deriv_st_one
    rw [cv', this]; simp; exact hK0

lemma cv_support (n : ℕ) {c : ℝ} (h : 2 * ((n : ℝ) + 1) < c) : cv n c = 0 := by
  refine smoothTransition.zero_of_nonpos ?_
  have : 2 ≤ c / ((n : ℝ) + 1) := (le_div_iff₀ (by positivity)).2 h.le
  linarith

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
    have hz : ∀ x : H3, x ∉ {x : H3 | ch x ≤ 2 * ((n : ℝ) + 1)} → cv n (ch x) = 0 := fun x hx => cv_support n (not_le.1 hx)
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
