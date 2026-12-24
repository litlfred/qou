import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.Convolution
import Mathlib.MeasureTheory.Constructions.HaarToSphere
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import QOU.Transcendental.MathlibExt.Dolbeault.DzbarDzOfRealIm

/-!
# The Cauchy transform on the plane

`dzbar_cauchy`: for `g` of class `C¹` with compact support, `cauchy g z = π⁻¹ ∫ g(w) / (z − w)`
solves `∂̄ u = g`. `cauchy_differentiableAt`: it is holomorphic outside the unit disc if `g`
vanishes there.

Archimedean step: T3 dzbar_cauchy
-/
set_option autoImplicit false
open Complex MeasureTheory Set Filter Topology
open scoped Real
namespace Dolbeault

theorem fderiv_apply_add (G : ℂ → ℂ) (z v : ℂ) :
    fderiv ℝ G z v + I * fderiv ℝ G z (v * I) = 2 * (dzbar G z * (starRingEnd ℂ) v) := by
  rw [rlinear_eq (fderiv ℝ G z) v, rlinear_eq (fderiv ℝ G z) (v * I), dzbar]
  simp only [map_mul, conj_I]
  linear_combination (fderiv ℝ G z 1 - I * fderiv ℝ G z I) / 2 * v * I_sq -
    (fderiv ℝ G z 1 + I * fderiv ℝ G z I) / 2 * (starRingEnd ℂ) v * I_sq

/-- **The Cauchy–Pompeiu formula** at `0`, for a function of compact support. -/
theorem integral_dzbar_mul_inv {G : ℂ → ℂ} (hG : ContDiff ℝ 1 G) (hc : HasCompactSupport G) :
    ∫ w, dzbar G w * w⁻¹ = -(π * G 0) := by
  have hc' : HasCompactSupport (fderiv ℝ G) := hc.fderiv ℝ
  have hcont : Continuous (fderiv ℝ G) := hG.continuous_fderiv le_rfl
  obtain ⟨R, hR⟩ := hc'.isCompact.isBounded.subset_closedBall 0
  set e : ℝ → ℂ := fun θ => exp (θ * I) with he
  have hec : Continuous e := by fun_prop
  have hen : ∀ θ, ‖e θ‖ = 1 := fun θ => norm_exp_ofReal_mul_I θ
  have hzero : ∀ r θ, max R 0 < |r| → fderiv ℝ G (r * e θ) = 0 := fun r θ hr => by
    by_contra h
    have := hR (subset_tsupport _ h)
    rw [mem_closedBall_zero_iff, norm_mul, hen, mul_one, norm_real, Real.norm_eq_abs] at this
    exact absurd (this.trans (le_max_left R 0)) (not_le.2 hr)
  let A : ℝ × ℝ → ℂ := fun p => fderiv ℝ G (p.1 * e p.2) (e p.2)
  let B : ℝ × ℝ → ℂ := fun p => fderiv ℝ G (p.1 * e p.2) (e p.2 * I)
  have hA : Continuous A := by
    have h1 : Continuous fun p : ℝ × ℝ => (p.1 : ℂ) * e p.2 := by fun_prop
    exact (hcont.comp h1).clm_apply (by fun_prop)
  have hB : Continuous B := by
    have h1 : Continuous fun p : ℝ × ℝ => (p.1 : ℂ) * e p.2 := by fun_prop
    exact (hcont.comp h1).clm_apply (by fun_prop)
  have hint : ∀ {f : ℝ × ℝ → ℂ}, Continuous f → (∀ r θ, max R 0 < |r| → f (r, θ) = 0) →
      IntegrableOn f (Ioi (0 : ℝ) ×ˢ Ioo (-π) π) := fun {f} hf h0 => by
    have h1 : IntegrableOn f (Icc 0 (max R 0) ×ˢ Icc (-π) π) :=
      hf.continuousOn.integrableOn_compact (isCompact_Icc.prod isCompact_Icc)
    refine h1.of_forall_diff_eq_zero (measurableSet_Ioi.prod measurableSet_Ioo) ?_
    rintro ⟨r, θ⟩ ⟨⟨hr, hθ⟩, hn⟩
    refine h0 r θ ?_
    by_contra hle
    rw [not_lt] at hle
    exact hn ⟨⟨le_of_lt hr, (le_abs_self r).trans hle⟩, Ioo_subset_Icc_self hθ⟩
  have hAi := hint hA fun r θ h => by simp only [A, hzero r θ h, ContinuousLinearMap.zero_apply]
  have hBi := hint hB fun r θ h => by simp only [B, hzero r θ h, ContinuousLinearMap.zero_apply]
  have hd : ∀ z, HasFDerivAt G (fderiv ℝ G z) z := fun z =>
    ((hG.differentiable le_rfl) z).hasFDerivAt
  -- radial integral
  have IA : ∫ p in Ioi (0 : ℝ) ×ˢ Ioo (-π) π, A p = -(2 * π * G 0) := by
    rw [Measure.volume_eq_prod] at hAi ⊢
    rw [IntegrableOn, ← Measure.prod_restrict] at hAi
    rw [← Measure.prod_restrict]
    rw [integral_prod_symm _ hAi]
    have h1 : ∀ θ : ℝ, ∫ r in Ioi (0 : ℝ), A (r, θ) = -G 0 := fun θ => by
      have hder : ∀ r ∈ Ici (0 : ℝ), HasDerivAt (fun r : ℝ => G (r * e θ)) (A (r, θ)) r :=
        fun r _ => by
          have h2 : HasDerivAt (fun r : ℝ => (r : ℂ) * e θ) (e θ) r := by
            simpa using (ofRealCLM.hasDerivAt (x := r)).mul_const (e θ)
          exact (hd _).comp_hasDerivAt r h2
      have hsupp : ∀ r : ℝ, max R 0 < r → A (r, θ) = 0 := fun r hr => by
        simp only [A, hzero r θ (hr.trans_le (le_abs_self r)), ContinuousLinearMap.zero_apply]
      obtain ⟨R', hR'⟩ := hc.isCompact.isBounded.subset_closedBall 0
      have hlim : Tendsto (fun r : ℝ => G (r * e θ)) atTop (𝓝 0) := by
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_gt_atTop R', eventually_ge_atTop 0] with r hr hr0
        by_contra h
        have := hR' (subset_tsupport _ (Ne.symm h))
        rw [mem_closedBall_zero_iff, norm_mul, hen, mul_one, norm_real, Real.norm_eq_abs,
          abs_of_nonneg hr0] at this
        exact absurd this (not_le.2 hr)
      have hi : IntegrableOn (fun r => A (r, θ)) (Ioi 0) := by
        have hcA : Continuous fun r => A (r, θ) := hA.comp (by fun_prop)
        have h1 : IntegrableOn (fun r => A (r, θ)) (Icc 0 (max R 0)) :=
          hcA.continuousOn.integrableOn_compact isCompact_Icc
        refine h1.of_forall_diff_eq_zero measurableSet_Ioi ?_
        rintro r ⟨hr, hn⟩
        refine hsupp r ?_
        by_contra hle
        exact hn ⟨le_of_lt hr, not_lt.1 hle⟩
      have := integral_Ioi_of_hasDerivAt_of_tendsto' hder hi hlim
      rw [this]; simp
    simp only [h1]
    rw [setIntegral_const]
    rw [Real.volume_real_Ioo_of_le (by linarith [Real.pi_pos] : -π ≤ π), real_smul]
    push_cast
    ring
  -- angular integral
  have IB : ∫ p in Ioi (0 : ℝ) ×ˢ Ioo (-π) π, B p = 0 := by
    rw [Measure.volume_eq_prod] at hBi ⊢
    rw [setIntegral_prod _ hBi]
    refine setIntegral_eq_zero_of_forall_eq_zero fun r hr => ?_
    have hr0 : (r : ℂ) ≠ 0 := ofReal_ne_zero.2 (ne_of_gt hr)
    have hder : ∀ θ ∈ uIcc (-π) π, HasDerivAt (fun θ : ℝ => (r : ℂ)⁻¹ * G (r * e θ)) (B (r, θ)) θ :=
      fun θ _ => by
        have h2 : HasDerivAt (fun θ : ℝ => (r : ℂ) * e θ) (r * (e θ * I)) θ := by
          have h3 : HasDerivAt (fun θ : ℝ => (θ : ℂ) * I) I θ := by
            simpa using (ofRealCLM.hasDerivAt (x := θ)).mul_const I
          exact (h3.cexp).const_mul (r : ℂ)
        have h4 := ((hd _).comp_hasDerivAt θ h2).const_mul (r : ℂ)⁻¹
        have h5 : fderiv ℝ G (r * e θ) (r * (e θ * I)) = r * B (r, θ) := by
          have := (fderiv ℝ G (r * e θ)).map_smul r (e θ * I)
          rwa [real_smul, real_smul] at this
        rw [h5, inv_mul_cancel_left₀ hr0] at h4
        exact h4
    have hcB : Continuous fun θ => B (r, θ) := hB.comp (by fun_prop)
    have h6 := intervalIntegral.integral_eq_sub_of_hasDerivAt hder (hcB.intervalIntegrable _ _)
    rw [intervalIntegral.integral_of_le (by linarith [Real.pi_pos]), integral_Ioc_eq_integral_Ioo]
      at h6
    rw [h6]
    have h7 : e π = e (-π) := by
      simp only [he, ofReal_neg, neg_mul, Complex.exp_neg, exp_pi_mul_I]; norm_num
    rw [h7, sub_self]
  rw [← Complex.integral_comp_polarCoord_symm, polarCoord_target]
  have hpt : ∀ p ∈ Ioi (0 : ℝ) ×ˢ Ioo (-π) π, p.1 • (dzbar G (Complex.polarCoord.symm p) *
      (Complex.polarCoord.symm p)⁻¹) = (1 / 2 : ℂ) * (A p + I * B p) := by
    rintro ⟨r, θ⟩ ⟨hr, -⟩
    have hr0 : (r : ℂ) ≠ 0 := ofReal_ne_zero.2 (ne_of_gt hr)
    have h1 : Complex.polarCoord.symm (r, θ) = r * e θ := by
      rw [Complex.polarCoord_symm_apply, he]
      simp only [exp_mul_I, ofReal_cos, ofReal_sin]
    have h2 : (starRingEnd ℂ) (e θ) = (e θ)⁻¹ := by
      rw [inv_def, normSq_eq_norm_sq, hen]; simp
    rw [h1]
    change _ = (1 / 2 : ℂ) * (fderiv ℝ G (r * e θ) (e θ) + I * fderiv ℝ G (r * e θ) (e θ * I))
    rw [fderiv_apply_add, h2, real_smul, mul_inv]
    field_simp
  rw [setIntegral_congr_fun (measurableSet_Ioi.prod measurableSet_Ioo) hpt, integral_const_mul,
    integral_add hAi (hBi.const_mul I), integral_const_mul, IA, IB]
  ring

theorem locallyIntegrable_inv : MeasureTheory.LocallyIntegrable (fun w : ℂ => w⁻¹) := by
  rw [locallyIntegrable_iff]
  intro K hK
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall 0
  have h1 : Integrable (fun w : ℂ => (Ioc 0 R).indicator (fun r : ℝ => r⁻¹) ‖w‖) := by
    rw [integrable_fun_norm_addHaar volume]
    have h2 : IntegrableOn (fun _ : ℝ => (1 : ℝ)) (Ioc 0 R) := integrableOn_const (by simp)
    refine ((integrable_indicator_iff measurableSet_Ioc).2 h2).integrableOn.congr ?_
    refine Eventually.of_forall fun r => ?_
    by_cases hr : r ∈ Ioc 0 R
    · simp [hr, Complex.finrank_real_complex, hr.1.ne']
    · simp [hr]
  have h3 : IntegrableOn (fun w : ℂ => w⁻¹) (Metric.closedBall 0 R) := by
    rw [← integrable_indicator_iff measurableSet_closedBall]
    refine h1.mono' ((measurable_inv).indicator measurableSet_closedBall).aestronglyMeasurable ?_
    refine Eventually.of_forall fun w => ?_
    by_cases hw : w ∈ Metric.closedBall (0 : ℂ) R
    · rw [indicator_of_mem hw]
      rcases eq_or_ne w 0 with rfl | h0
      · simp
      · rw [indicator_of_mem (show ‖w‖ ∈ Ioc 0 R from
          ⟨norm_pos_iff.2 h0, mem_closedBall_zero_iff.1 hw⟩), norm_inv]
    · rw [indicator_of_notMem hw, norm_zero]
      exact indicator_nonneg (fun r hr => inv_nonneg.2 hr.1.le) _
  exact h3.mono_set hR

/-- The Cauchy transform. -/
noncomputable def cauchy (g : ℂ → ℂ) (z : ℂ) : ℂ := (π : ℂ)⁻¹ * ∫ w, w⁻¹ * g (z - w)

theorem cauchy_hasFDerivAt {g : ℂ → ℂ} (hg : ContDiff ℝ 1 g) (hc : HasCompactSupport g) (z v : ℂ) :
    DifferentiableAt ℝ (cauchy g) z ∧
      fderiv ℝ (cauchy g) z v = (π : ℂ)⁻¹ * ∫ w, w⁻¹ * fderiv ℝ g (z - w) v := by
  have h := (hc.hasFDerivAt_convolution_right (ContinuousLinearMap.mul ℝ ℂ) locallyIntegrable_inv
    hg z).const_mul (π : ℂ)⁻¹
  have h' : HasFDerivAt (cauchy g) _ z := h
  refine ⟨h'.differentiableAt, ?_⟩
  rw [h'.fderiv, ContinuousLinearMap.smul_apply, smul_eq_mul]
  congr 1
  have hi := (hc.fderiv ℝ).convolutionExists_right ((ContinuousLinearMap.mul ℝ ℂ).precompR ℂ)
    locallyIntegrable_inv (hg.continuous_fderiv le_rfl) z
  exact (ContinuousLinearMap.integral_apply hi v)

/-- **`∂̄` of the Cauchy transform.** -/
theorem dzbar_cauchy {g : ℂ → ℂ} (hg : ContDiff ℝ 1 g) (hc : HasCompactSupport g) (z : ℂ) :
    dzbar (cauchy g) z = g z := by
  have hG : ContDiff ℝ 1 fun w => g (z - w) := hg.comp (contDiff_const.sub contDiff_id)
  have hGc : HasCompactSupport fun w => g (z - w) :=
    hc.comp_homeomorph (Homeomorph.subLeft z)
  have hP := integral_dzbar_mul_inv hG hGc
  have hd : ∀ w v, fderiv ℝ (fun w => g (z - w)) w v = -fderiv ℝ g (z - w) v := fun w v => by
    have h1 : HasFDerivAt (fun w => z - w) (-ContinuousLinearMap.id ℝ ℂ) w := by
      simpa using (hasFDerivAt_id w).const_sub z
    have h2 := ((hg.differentiable le_rfl (z - w)).hasFDerivAt.comp w h1).fderiv
    change fderiv ℝ (g ∘ fun w => z - w) w v = _
    rw [h2]; simp
  have hi : ∀ v, Integrable fun w => w⁻¹ * fderiv ℝ g (z - w) v := fun v => by
    have hi := (hc.fderiv ℝ).convolutionExists_right ((ContinuousLinearMap.mul ℝ ℂ).precompR ℂ)
      locallyIntegrable_inv (hg.continuous_fderiv le_rfl) z
    exact hi.apply_continuousLinearMap v
  rw [dzbar, (cauchy_hasFDerivAt hg hc z 1).2, (cauchy_hasFDerivAt hg hc z I).2]
  have e : ∀ w, dzbar (fun w => g (z - w)) w * w⁻¹ = -(1 / 2 : ℂ) * (w⁻¹ * fderiv ℝ g (z - w) 1 +
      I * (w⁻¹ * fderiv ℝ g (z - w) I)) := fun w => by
    rw [dzbar, hd, hd]; ring
  simp only [e] at hP
  rw [integral_const_mul, integral_add (hi 1) ((hi I).const_mul I), integral_const_mul,
    sub_zero] at hP
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
  rw [show ((π : ℂ)⁻¹ * (∫ w, w⁻¹ * fderiv ℝ g (z - w) 1) +
    I * ((π : ℂ)⁻¹ * ∫ w, w⁻¹ * fderiv ℝ g (z - w) I)) / 2 = (π : ℂ)⁻¹ * (π * g z) by
      linear_combination -(π : ℂ)⁻¹ * hP, inv_mul_cancel_left₀ hπ]

theorem cauchy_eq {g : ℂ → ℂ} (h1 : ∀ w, 1 < ‖w‖ → g w = 0) (z : ℂ) :
    cauchy g z = (π : ℂ)⁻¹ * ∫ w in Metric.closedBall 0 1, (z - w)⁻¹ * g w := by
  rw [cauchy, ← integral_sub_left_eq_self (fun w => w⁻¹ * g (z - w)) volume z]
  simp only [sub_sub_cancel]
  rw [setIntegral_eq_integral_of_forall_compl_eq_zero fun w hw => by
    rw [h1 w (by simpa using hw), mul_zero]]

/-- The Cauchy transform is holomorphic outside the support. -/
theorem cauchy_differentiableAt {g : ℂ → ℂ} (hg : ContinuousOn g (Metric.closedBall 0 1))
    (h1 : ∀ w, 1 < ‖w‖ → g w = 0)
    {z : ℂ} (hz : 1 < ‖z‖) : DifferentiableAt ℂ (cauchy g) z := by
  have e : cauchy g = fun z => (π : ℂ)⁻¹ * ∫ w in Metric.closedBall 0 1, (z - w)⁻¹ * g w :=
    funext (cauchy_eq h1)
  rw [e]
  refine DifferentiableAt.const_mul ?_ _
  obtain ⟨C, hC⟩ := (isCompact_closedBall (0 : ℂ) 1).exists_bound_of_continuousOn hg
  set ε := (‖z‖ - 1) / 2 with hε
  have hε0 : 0 < ε := by rw [hε]; linarith
  have hfar : ∀ x ∈ Metric.ball z ε, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, ε ≤ ‖x - w‖ :=
    fun x hx w hw => by
      rw [mem_ball_iff_norm] at hx
      rw [mem_closedBall_zero_iff] at hw
      have h2 : ‖z‖ ≤ ‖x - z‖ + ‖x - w‖ + ‖w‖ := by
        calc ‖z‖ = ‖-(x - z) + (x - w) + w‖ := by congr 1; ring
          _ ≤ ‖-(x - z)‖ + ‖x - w‖ + ‖w‖ := norm_add₃_le
          _ = _ := by rw [norm_neg]
      linarith
  have hne : ∀ x ∈ Metric.ball z ε, ∀ w ∈ Metric.closedBall (0 : ℂ) 1, x - w ≠ 0 :=
    fun x hx w hw => norm_pos_iff.1 (hε0.trans_le (hfar x hx w hw))
  have hcont : ∀ x ∈ Metric.ball z ε, ContinuousOn (fun w => (x - w)⁻¹ * g w)
      (Metric.closedBall 0 1) := fun x hx =>
    ((continuousOn_const.sub continuousOn_id).inv₀ (hne x hx)).mul hg
  have hz' : z ∈ Metric.ball z ε := Metric.mem_ball_self hε0
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (x₀ := z) (μ := volume.restrict (Metric.closedBall (0 : ℂ) 1)) (F := fun x w => (x - w)⁻¹ * g w)
    (F' := fun x w => -((x - w) ^ 2)⁻¹ * g w) (bound := fun _ => (ε ^ 2)⁻¹ * C)
    hε0 ?_ ?_ ?_ ?_ ?_ ?_
  · exact h.2.differentiableAt
  · filter_upwards [Metric.ball_mem_nhds z hε0] with x hx
    exact (hcont x hx).aestronglyMeasurable measurableSet_closedBall
  · exact (hcont z hz').integrableOn_compact (isCompact_closedBall _ _)
  · refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_closedBall
    exact ((((continuousOn_const.sub continuousOn_id).pow 2).inv₀
      fun w hw => pow_ne_zero 2 (hne z hz' w hw)).neg).mul hg
  · refine (ae_restrict_iff' measurableSet_closedBall).2 (Eventually.of_forall fun w hw x hx => ?_)
    rw [norm_mul, norm_neg, norm_inv, norm_pow]
    exact mul_le_mul (inv_anti₀ (by positivity) (pow_le_pow_left₀ hε0.le (hfar x hx w hw) 2))
      (hC w hw) (norm_nonneg _) (by positivity)
  · exact integrableOn_const (by simp [(isCompact_closedBall (0 : ℂ) 1).measure_lt_top.ne])
  · refine (ae_restrict_iff' measurableSet_closedBall).2 (Eventually.of_forall fun w hw x hx => ?_)
    have h3 : HasDerivAt (fun x => x - w) 1 x := (hasDerivAt_id x).sub_const w
    have h4 := (h3.inv (hne x hx w hw)).mul_const (g w)
    convert h4 using 1
    ring

end Dolbeault
