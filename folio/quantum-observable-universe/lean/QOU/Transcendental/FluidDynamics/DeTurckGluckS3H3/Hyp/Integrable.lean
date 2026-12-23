import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.DistanceDistribution
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators

/-!
# Local integrability of the kernels in hyperbolic space

Archimedean step: T3 integrability of a singularity of order two in dimension three

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

/-- **The balls are relatively compact.** -/
lemma isCompact_ch_le (C : ℝ) : IsCompact {x : H3 | ch x ≤ C} := by
  rw [isOpenEmbedding_coords.isInducing.isCompact_iff]
  have e : coords '' {x : H3 | ch x ≤ C} = {p : ℂ × ℝ | ‖p.1‖ ^ 2 + p.2 ^ 2 + 1 ≤ 2 * C * p.2 ∧ 0 ≤ p.2} := by
    ext p
    constructor
    · rintro ⟨x, hx, rfl⟩
      have h := x.pos
      refine ⟨?_, h.le⟩
      change ‖x.z‖ ^ 2 + x.t ^ 2 + 1 ≤ 2 * C * x.t
      have hx' : (x.z.re ^ 2 + x.z.im ^ 2 + x.t ^ 2 + 1) * x.t⁻¹ / 2 ≤ C := (ch_eq x).symm.trans_le hx
      rw [div_le_iff₀ two_pos, ← div_eq_mul_inv, div_le_iff₀ h] at hx'
      rw [Complex.sq_norm, Complex.normSq_apply]; linarith
    · rintro ⟨h1, h2⟩
      have hp : 0 < p.2 := lt_of_le_of_ne h2 fun h => by
        rw [← h] at h1; nlinarith [sq_nonneg ‖p.1‖]
      refine ⟨⟨p.1, p.2, hp⟩, ?_, rfl⟩
      refine (ch_eq _).trans_le ?_
      change (p.1.re ^ 2 + p.1.im ^ 2 + p.2 ^ 2 + 1) * p.2⁻¹ / 2 ≤ C
      rw [Complex.sq_norm, Complex.normSq_apply] at h1
      rw [div_le_iff₀ two_pos, ← div_eq_mul_inv, div_le_iff₀ hp]; linarith
  rw [e]
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · have c1 : IsClosed {p : ℂ × ℝ | ‖p.1‖ ^ 2 + p.2 ^ 2 + 1 ≤ 2 * C * p.2} := isClosed_le (by fun_prop) (by fun_prop)
    have c2 : IsClosed {p : ℂ × ℝ | 0 ≤ p.2} := isClosed_le (by fun_prop) (by fun_prop)
    exact c1.inter c2
  · refine (Metric.isBounded_closedBall (x := (0 : ℂ × ℝ)) (r := 2 * |C|)).subset fun p ⟨h1, h2⟩ => ?_
    have hC : C ≤ |C| := le_abs_self C
    have hC0 := abs_nonneg C
    have h3 : p.2 ≤ 2 * |C| := by
      by_contra h
      push_neg at h
      nlinarith [sq_nonneg ‖p.1‖, mul_le_mul_of_nonneg_right hC h2]
    have h4 : ‖p.1‖ ≤ 2 * |C| := by
      refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
      nlinarith [mul_le_mul_of_nonneg_right hC h2, sq_nonneg (p.2 - |C|)]
    rw [mem_closedBall_zero_iff, Prod.norm_def, Real.norm_of_nonneg h2]
    exact max_le h4 h3

lemma mem_ball_iff_ch {x : H3} {R : ℝ} (hR : 0 < R) : x ∈ Metric.ball 1 R ↔ ch x < cosh R := by
  rw [Metric.mem_ball, ch, cosh_lt_cosh, abs_of_nonneg dist_nonneg, abs_of_pos hR]

lemma vol_singleton (x : H3) : vol {x} = 0 := DeTurckGluck.hyperbolicSpace.vol_singleton x

lemma ae_ne (x : H3) : ∀ᵐ y ∂vol, y ≠ x := by simpa [ae_iff] using vol_singleton x

instance : IsFiniteMeasureOnCompacts vol := ⟨fun {K} hK => by
  obtain ⟨R, hR0, hR⟩ := hK.isBounded.subset_ball_lt 0 1
  refine (measure_mono hR).trans_lt ?_
  rw [vol_ball 1 hR0]; exact ENNReal.ofReal_lt_top⟩

lemma aesm_of_continuousOn {E : Type*} [NormedAddCommGroup E] [SecondCountableTopologyEither H3 E] {f : H3 → E}
    (h : ContinuousOn f {1}ᶜ) : AEStronglyMeasurable f vol := by
  have h1 := h.aestronglyMeasurable (μ := vol) (measurableSet_singleton (1 : H3)).compl
  have h2 : vol.restrict ({1}ᶜ : Set H3) = vol := Measure.restrict_eq_self_of_ae_mem ((ae_ne 1).mono fun _ h => h)
  rwa [h2] at h1

lemma integrableOn_ball {E : Type*} [NormedAddCommGroup E] {f : H3 → E} (hf : AEStronglyMeasurable f vol) {R C : ℝ} (hR : 0 < R)
    (h : ∀ x ∈ Metric.ball (1 : H3) R, x ≠ 1 → ‖f x‖ * ‖hy x‖ ^ 2 ≤ C) : IntegrableOn f (Metric.ball 1 R) vol := by
  refine ⟨hf.restrict, ?_⟩
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have hm : Measurable fun r : ℝ => ENNReal.ofReal (C / sinh r ^ 2) := by fun_prop
  calc ∫⁻ x in Metric.ball 1 R, ‖f x‖ₑ ∂vol ≤ ∫⁻ x in Metric.ball 1 R, ENNReal.ofReal (C / sinh (dist x 1) ^ 2) ∂vol := by
        refine lintegral_mono_ae ?_
        filter_upwards [ae_restrict_of_ae (ae_ne 1), ae_restrict_mem Metric.isOpen_ball.measurableSet] with x h1 h2
        have hs : 0 < sinh (dist x 1) := sinh_pos_iff.2 (dist_pos.2 h1)
        rw [← ofReal_norm]
        refine ENNReal.ofReal_le_ofReal ((le_div_iff₀ (by positivity)).2 ?_)
        rw [← norm_hy]; exact h x h2 h1
    _ = ∫⁻ r in Ioo 0 R, ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * ENNReal.ofReal (C / sinh r ^ 2) := by
        have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 R))
          (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
        rw [← DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) hR
            (fun r h0 _ => vol_ball 1 h0), lintegral_map hm hd] at e
        exact e
    _ ≤ ∫⁻ r in Ioo 0 R, ENNReal.ofReal (4 * π * |C|) := by
        refine setLIntegral_mono measurable_const fun r hr => ?_
        have hs := sinh_pos_iff.2 hr.1
        rw [← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
        refine ENNReal.ofReal_le_ofReal ?_
        rw [DeTurckGluck.sphereArea, mul_assoc, mul_div_cancel₀ _ (by positivity)]
        exact mul_le_mul_of_nonneg_left (le_abs_self C) (by positivity)
    _ < ⊤ := by
        rw [setLIntegral_const, Real.volume_Ioo]
        exact ENNReal.mul_lt_top ENNReal.ofReal_lt_top ENNReal.ofReal_lt_top

/-- **Local integrability.** -/
theorem locallyIntegrable_of_bound {E : Type*} [NormedAddCommGroup E] {f : H3 → E} (hf : AEStronglyMeasurable f vol) {g : H3 → ℝ}
    (hg : Continuous g) (h : ∀ x, x ≠ 1 → ‖f x‖ * ‖hy x‖ ^ 2 ≤ g x) : LocallyIntegrable f vol := by
  refine fun x => ?_
  set R := dist x 1 + 1 with hR
  have hR0 : 0 < R := by positivity
  obtain ⟨C, hC⟩ := (isCompact_ch_le (cosh R)).exists_bound_of_continuousOn hg.continuousOn
  refine ⟨Metric.ball 1 R, Metric.isOpen_ball.mem_nhds (by rw [Metric.mem_ball, hR]; linarith), integrableOn_ball hf hR0 (C := C)
    fun y hy h1 => (h y h1).trans ((le_abs_self _).trans (hC y ((mem_ball_iff_ch hR0).1 hy).le))⟩

/-- `dhy` with values in the operators. -/
noncomputable def dhyL (x : H3) : T3 →L[ℝ] T3 := ∑ i, (EuclideanSpace.proj (𝕜 := ℝ) (i : Fin 3)).smulRight (dhy x (bas i))

lemma dhyL_apply (x : H3) (v : T3) : dhyL x v = dhy x v := by
  refine PiLp.ext fun i => ?_
  simp only [dhyL, Fin.sum_univ_three, ContinuousLinearMap.add_apply, ContinuousLinearMap.smulRight_apply, PiLp.proj_apply,
    PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  fin_cases i <;> simp [dhy, bas_apply] <;> ring

lemma continuous_dhy {U : H3 → T3} (hU : Continuous U) : Continuous fun x => dhy x (U x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_hy_apply 2; have h4 := continuous_t
  have u0 : Continuous fun x => U x 0 := (EuclideanSpace.proj (𝕜 := ℝ) (0 : Fin 3)).continuous.comp hU
  have u1 : Continuous fun x => U x 1 := (EuclideanSpace.proj (𝕜 := ℝ) (1 : Fin 3)).continuous.comp hU
  have u2 : Continuous fun x => U x 2 := (EuclideanSpace.proj (𝕜 := ℝ) (2 : Fin 3)).continuous.comp hU
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

lemma continuous_dhyL : Continuous dhyL :=
  continuous_finset_sum _ fun i _ => ((ContinuousLinearMap.smulRightL ℝ T3 T3) (EuclideanSpace.proj (𝕜 := ℝ) i)).continuous.comp
    (continuous_dhy continuous_const)

/-- The kernel `ker` with values in the operators. -/
noncomputable def kerL (x : H3) : T3 →L[ℝ] T3 := kp (ch x) • (crossL (hy x)).comp (dhyL x)

lemma kerL_apply (x : H3) (v : T3) : kerL x v = ker x v := by
  change kp (ch x) • cross (hy x) (dhyL x v) = _
  rw [dhyL_apply, ker]

/-- The kernel `v ↦ f(ch x) ⟨∇ch, v⟩`. -/
noncomputable def dotL (f : ℝ → ℝ) (x : H3) : T3 →L[ℝ] ℝ := f (ch x) • innerSL ℝ (gch x)

lemma dotL_apply (f : ℝ → ℝ) (x : H3) (v : T3) : dotL f x v = f (ch x) * inner ℝ (gch x) v := rfl

lemma continuousOn_comp_ch {f : ℝ → ℝ} (hf : ContinuousOn f (Ioi 1)) : ContinuousOn (fun x => f (ch x)) {1}ᶜ :=
  hf.comp continuous_ch.continuousOn fun _ hx => one_lt_ch hx

lemma continuousOn_kq : ContinuousOn (fun x => kq (ch x)) {1}ᶜ :=
  continuousOn_comp_ch fun _ hc => (hasDerivAt_kq hc).continuousAt.continuousWithinAt

lemma continuousOn_kp : ContinuousOn (fun x => kp (ch x)) {1}ᶜ := continuous_ch.continuousOn.mul continuousOn_kq

lemma continuousOn_kq' : ContinuousOn (fun x => kq' (ch x)) {1}ᶜ := by
  refine ContinuousOn.div (((continuousOn_const.mul continuous_ch.continuousOn).mul continuousOn_kq).neg)
    ((continuous_ch.pow 2).sub continuous_const).continuousOn fun x hx => ?_
  have := one_lt_ch hx; nlinarith

lemma continuousOn_kp' : ContinuousOn (fun x => kp' (ch x)) {1}ᶜ :=
  continuousOn_kq.add (continuous_ch.continuousOn.mul continuousOn_kq')

lemma continuous_gch : Continuous gch := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_ch; have h4 := continuous_t
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> fun_prop)

lemma norm_gch (x : H3) : ‖gch x‖ = ‖hy x‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [← real_inner_self_eq_norm_sq, ← real_inner_self_eq_norm_sq, inner3, inner3]
  simp [gch]
  grind

lemma kq_mul {x : H3} (h : x ≠ 1) : kq (ch x) * ‖hy x‖ ^ 3 = 1 := by
  rw [ch, norm_hy, kq_cosh (dist_pos.2 h), inv_mul_cancel₀ (pow_ne_zero 3 (sinh_pos_iff.2 (dist_pos.2 h)).ne')]

lemma kq_pos {x : H3} (h : x ≠ 1) : 0 < kq (ch x) := by
  rw [ch, kq_cosh (dist_pos.2 h)]; have := sinh_pos_iff.2 (dist_pos.2 h); positivity

theorem locallyIntegrable_kerL : LocallyIntegrable kerL vol := by
  refine locallyIntegrable_of_bound (g := fun x => ch x * (‖crossL‖ * ‖dhyL x‖)) (aesm_of_continuousOn
    (continuousOn_kp.smul ((crossL.continuous.comp continuous_hy).clm_comp continuous_dhyL).continuousOn))
    (continuous_ch.mul (continuous_const.mul continuous_dhyL.norm)) fun x hx => ?_
  have h1 := kq_mul hx
  have h2 := (kq_pos hx).le
  have h3 := (ch_pos x).le
  have h4 : ‖(crossL (hy x)).comp (dhyL x)‖ ≤ ‖crossL‖ * ‖hy x‖ * ‖dhyL x‖ :=
    (ContinuousLinearMap.opNorm_comp_le _ _).trans (mul_le_mul_of_nonneg_right (crossL.le_opNorm _) (norm_nonneg _))
  rw [kerL, norm_smul, kp, Real.norm_of_nonneg (mul_nonneg h3 h2)]
  calc _ ≤ ch x * kq (ch x) * (‖crossL‖ * ‖hy x‖ * ‖dhyL x‖) * ‖hy x‖ ^ 2 := by gcongr
    _ = ch x * (‖crossL‖ * ‖dhyL x‖) * (kq (ch x) * ‖hy x‖ ^ 3) := by ring
    _ = _ := by rw [h1, mul_one]

theorem locallyIntegrable_dotL : LocallyIntegrable (dotL kq) vol := by
  refine locallyIntegrable_of_bound (g := fun _ => 1) (aesm_of_continuousOn
    (continuousOn_kq.smul ((innerSL ℝ).continuous.comp continuous_gch).continuousOn)) continuous_const fun x hx => ?_
  rw [dotL, norm_smul, innerSL_apply_norm, norm_gch, Real.norm_of_nonneg (kq_pos hx).le, ← kq_mul hx]
  exact le_of_eq (by ring)

end QOU.FluidDynamics.H3
