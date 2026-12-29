import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelDisc.IsBorelLaplaceSumSuperposition

/-!
# McSpirit–Rolen, Theorem 1.5: functions holomorphic near a Borel disc

A step of `Theorem15`.

Archimedean step: T2 isBorelLaplaceSum_taylor
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- **A function holomorphic near a Borel disc is the Borel–Laplace sum of its Taylor series.** The
disc is `Re(e^{iθ}/z) ≥ Re(e^{iθ}/w)`, the disc with diameter from `0` in the direction `θ`, that
has `w` on its boundary. -/
theorem isBorelLaplaceSum_taylor {H : ℂ → ℂ} {U : Set ℂ} (hU : IsOpen U)
    (hH : DifferentiableOn ℂ H U) {θ : ℝ} {w : ℂ} (hw : 0 < (exp (θ * I) / w).re)
    (hw' : 0 < (w * exp (-(θ * I))).re)
    (hD : Metric.closedBall (exp (θ * I) / (2 * (exp (θ * I) / w).re : ℝ))
      (2 * (exp (θ * I) / w).re)⁻¹ ⊆ U) :
    IsBorelLaplaceSum (taylorSeries H) θ w (H w) := by
  set e := exp (θ * I) with he
  have hen : ‖e‖ = 1 := norm_exp_ofReal_mul_I θ
  set ρ := (e / w).re with hρ
  set c : ℂ := e / (2 * ρ : ℝ) with hc
  have hw0 : w ≠ 0 := by rintro rfl; simp at hw'
  have hcn : ‖c‖ = (2 * ρ)⁻¹ := by
    rw [hc, norm_div, hen, norm_real, Real.norm_of_nonneg (by positivity), one_div]
  -- a larger circle
  obtain ⟨δ, hδ, hsub⟩ := (isCompact_closedBall c (2 * ρ)⁻¹).exists_cthickening_subset_open hU hD
  set R := (2 * ρ)⁻¹ + δ with hR
  have hball : Metric.closedBall c R ⊆ U := by
    refine subset_trans ?_ hsub
    rw [cthickening_closedBall hδ.le (by positivity), hR, add_comm]
  have hcR : ‖c‖ < R := by rw [hcn]; linarith
  have hR0 : 0 < R := (norm_nonneg c).trans_lt hcR
  have hHd := hH.mono hball
  -- the key identity for the circles through `0`
  have hid : ∀ z : ℂ, z ≠ 0 → ‖z - c‖ ^ 2 - (2 * ρ)⁻¹ ^ 2 = ‖z‖ ^ 2 * (1 - (e / z).re / ρ) :=
    fun z hz => by
    have h1 : (e / z).re * ‖z‖ ^ 2 = (e * (starRingEnd ℂ) z).re := by
      rw [← normSq_eq_norm_sq, ← re_mul_ofReal, normSq_eq_conj_mul_self]; congr 1; field_simp
    have h2 : (z * (starRingEnd ℂ) c).re = (e * (starRingEnd ℂ) z).re / (2 * ρ) := by
      rw [hc, map_div₀, conj_ofReal, mul_div_assoc', div_ofReal_re]
      congr 1; simp [mul_re]; ring
    rw [← normSq_eq_norm_sq, normSq_sub, normSq_eq_norm_sq, normSq_eq_norm_sq, hcn, h2, ← h1]
    field_simp; ring
  have hκ : 0 < R ^ 2 - (2 * ρ)⁻¹ ^ 2 := by
    have : 0 < (2 * ρ)⁻¹ := by positivity
    rw [hR]; nlinarith
  have hsph : ∀ x : ℝ, circleMap c R x ∈ Metric.sphere c R := circleMap_mem_sphere c hR0.le
  have hz0 : ∀ x : ℝ, circleMap c R x ≠ 0 := fun x h0 => by
    have := hsph x
    rw [h0, Metric.mem_sphere, dist_eq_norm, zero_sub, norm_neg] at this
    linarith
  have hcont : Continuous fun x => H (circleMap c R x) :=
    hHd.continuousOn.comp_continuous (continuous_circleMap c R) fun x =>
      Metric.sphere_subset_closedBall (hsph x)
  have hder : Continuous fun x => deriv (circleMap c R) x := by
    simp only [deriv_circleMap]; fun_prop
  have hainv : Continuous fun x => (circleMap c R x)⁻¹ := (continuous_circleMap c R).inv₀ hz0
  set m : ℝ → ℂ := fun x =>
    (2 * π * I)⁻¹ * (deriv (circleMap c R) x * (H (circleMap c R x) * (circleMap c R x)⁻¹)) with hm
  have hmc : Continuous m := continuous_const.mul (hder.mul (hcont.mul hainv))
  have hper : ∀ {g : ℝ → ℂ}, Continuous g → Function.Periodic g (2 * π) →
      ∃ K, ∀ x, ‖g x‖ ≤ K := fun {g} hg hp => by
    obtain ⟨K, hK⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 0 + 2 * π)).exists_bound_of_continuousOn
      hg.continuousOn
    refine ⟨K, fun x => ?_⟩
    obtain ⟨y, hy, hxy⟩ := hp.exists_mem_Ico₀ Real.two_pi_pos x
    rw [hxy]; exact hK y ⟨hy.1, by linarith [hy.2]⟩
  have hp0 := periodic_circleMap c R
  obtain ⟨A, hA⟩ := hper hainv fun x => by simp only [hp0 x]
  obtain ⟨M, hM⟩ := hper hmc fun x => by
    simp only [hm, deriv_circleMap, hp0 x, periodic_circleMap 0 R x]
  have hη : ∀ x, ρ * (R ^ 2 - (2 * ρ)⁻¹ ^ 2) / (‖c‖ + R) ^ 2 ≤
      (e * (w⁻¹ - (circleMap c R x)⁻¹)).re := fun x => by
    have h1 := hid _ (hz0 x)
    have h2 : ‖circleMap c R x - c‖ = R := by
      have := hsph x; rwa [Metric.mem_sphere, dist_eq_norm] at this
    have h3 : ‖circleMap c R x‖ ≤ ‖c‖ + R := by
      calc _ = ‖c + (circleMap c R x - c)‖ := by congr 1; ring
        _ ≤ _ := (norm_add_le _ _).trans_eq (by rw [h2])
    have h4 : 0 < ‖circleMap c R x‖ := norm_pos_iff.2 (hz0 x)
    rw [h2] at h1
    have h5 : (e * (w⁻¹ - (circleMap c R x)⁻¹)).re = ρ - (e / circleMap c R x).re := by
      rw [mul_sub, sub_re, ← div_eq_mul_inv, ← div_eq_mul_inv]
    have h6 : ρ - (e / circleMap c R x).re =
        ρ * (R ^ 2 - (2 * ρ)⁻¹ ^ 2) / ‖circleMap c R x‖ ^ 2 := by
      rw [h1]; field_simp
    rw [h5, h6]; gcongr
  have hmain := isBorelLaplaceSum_superposition hmc hainv hA hM
    (η := ρ * (R ^ 2 - (2 * ρ)⁻¹ ^ 2) / (‖c‖ + R) ^ 2) (by positivity) hw' hη
  have h2pi : (2 * π * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  have e1 : (PowerSeries.mk fun n => ∫ x in (0 : ℝ)..2 * π, m x * (circleMap c R x)⁻¹ ^ n) =
      taylorSeries H := by
    ext n
    rw [PowerSeries.coeff_mk, taylorSeries, PowerSeries.coeff_mk]
    have h1 := circleIntegral_taylor hcR hHd n 0
    rw [zero_add] at h1
    rw [← mul_right_inj' h2pi, ← h1, circleIntegral, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    simp only [hm, smul_eq_mul, quot, pow_succ, mul_inv, inv_pow]
    field_simp
  have hwb : w ∈ Metric.ball c R := by
    have h1 := hid w hw0
    rw [← hρ, div_self hw.ne', sub_self, mul_zero, sub_eq_zero] at h1
    rw [Metric.mem_ball, dist_eq_norm,
      (pow_left_inj₀ (norm_nonneg _) (by positivity) two_ne_zero).1 h1]
    linarith
  have e2 : (w⁻¹ * ∫ x in (0 : ℝ)..2 * π, m x / (w⁻¹ - (circleMap c R x)⁻¹)) = H w := by
    have h1 := circleIntegral_sub_inv_smul_of_differentiable_on_off_countable countable_empty hwb
      hHd.continuousOn fun z hz => (hHd z (Metric.ball_subset_closedBall hz.1)).differentiableAt
        (mem_of_superset (Metric.isOpen_ball.mem_nhds hz.1) Metric.ball_subset_closedBall)
    rw [← mul_right_inj' h2pi, ← smul_eq_mul (2 * π * I) (H w), ← h1, circleIntegral,
      ← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_const_mul]
    refine intervalIntegral.integral_congr fun x _ => ?_
    have h3 : circleMap c R x - w ≠ 0 := fun h0 => by
      have := hsph x; rw [sub_eq_zero.1 h0] at this
      exact absurd this (Metric.mem_ball.1 hwb).ne
    have h4 : w⁻¹ - (circleMap c R x)⁻¹ = (circleMap c R x - w) * (w * circleMap c R x)⁻¹ := by
      have := hz0 x
      field_simp
    have := hz0 x
    simp only [hm, smul_eq_mul]
    rw [h4]; field_simp
  rw [e1, e2] at hmain
  exact hmain

end QOU.MassTheory.McSpiritRolenModularResurgence
