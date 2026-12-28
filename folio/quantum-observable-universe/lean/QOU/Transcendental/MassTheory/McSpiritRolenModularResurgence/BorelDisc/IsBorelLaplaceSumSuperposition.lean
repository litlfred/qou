import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.BorelDisc.CircleIntegralTaylor

/-!
# `isBorelLaplaceSum_superposition`

A step of `BorelDisc`.

Archimedean step: T2 isBorelLaplaceSum_superposition
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- The Borel–Laplace sum of a superposition `∫ m(x) / (1 - a(x) w) dx` of geometric series. -/
theorem isBorelLaplaceSum_superposition {m a : ℝ → ℂ} (hm : Continuous m) (ha : Continuous a)
    {A M : ℝ} (hA : ∀ x, ‖a x‖ ≤ A) (hM : ∀ x, ‖m x‖ ≤ M) {θ η : ℝ} (hη : 0 < η) {w : ℂ}
    (hw' : 0 < (w * exp (-(θ * I))).re)
    (h : ∀ x, η ≤ (exp (θ * I) * (w⁻¹ - a x)).re) :
    IsBorelLaplaceSum (PowerSeries.mk fun n => ∫ x in (0 : ℝ)..2 * π, m x * a x ^ n) θ w
      (w⁻¹ * ∫ x in (0 : ℝ)..2 * π, m x / (w⁻¹ - a x)) := by
  have hpi := Real.two_pi_pos
  have hA0 : 0 ≤ A := (norm_nonneg _).trans (hA 0)
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM 0)
  set e := exp (θ * I) with he
  set φ : PowerSeries ℂ := PowerSeries.mk fun n => ∫ x in (0 : ℝ)..2 * π, m x * a x ^ n with hφ
  set B : ℂ → ℂ := fun u => ∫ x in (0 : ℝ)..2 * π, m x * exp (a x * u) with hB
  have hbn : ∀ n (x : ℝ) (u : ℂ), ‖m x * a x ^ n / n.factorial * u ^ n‖ ≤
      M * ((A * ‖u‖) ^ n / n.factorial) := fun n x u => by
    rw [norm_mul, norm_div, norm_mul, norm_pow, norm_pow, norm_natCast, mul_pow]
    calc _ ≤ M * A ^ n / n.factorial * ‖u‖ ^ n := by gcongr <;> [exact hM x; exact hA x]
      _ = _ := by ring
  have hcoef : ∀ n (u : ℂ), PowerSeries.coeff n (borel 1 φ) * u ^ n =
      ∫ x in (0 : ℝ)..2 * π, m x * a x ^ n / n.factorial * u ^ n := fun n u => by
    rw [coeff_borel_one', hφ, PowerSeries.coeff_mk, intervalIntegral.integral_mul_const,
      intervalIntegral.integral_div]
  have hsum : ∀ u, HasSum (fun n => PowerSeries.coeff n (borel 1 φ) * u ^ n) (B u) := fun u => by
    simp only [hcoef]
    refine intervalIntegral.hasSum_integral_of_dominated_convergence
      (fun n _ => M * ((A * ‖u‖) ^ n / n.factorial))
      (fun n => (by fun_prop : Continuous _).aestronglyMeasurable)
      (fun n => .of_forall fun x _ => hbn n x u)
      (.of_forall fun x _ => (Real.summable_pow_div_factorial _).mul_left M)
      intervalIntegrable_const (.of_forall fun x _ => ?_)
    have := (NormedSpace.expSeries_div_hasSum_exp ℂ (a x * u)).mul_left (m x)
    rw [← exp_eq_exp_ℂ] at this
    exact this.congr_fun fun n => by rw [mul_pow]; ring
  have hBd : Differentiable ℂ B := fun u => by
    have h1 : DifferentiableOn ℂ (fun u => ∑' n, PowerSeries.coeff n (borel 1 φ) * u ^ n)
        (Metric.ball 0 (‖u‖ + 1)) := by
      refine differentiableOn_tsum_of_summable_norm
        (u := fun n => 2 * π * M * ((A * (‖u‖ + 1)) ^ n / n.factorial))
        ((Real.summable_pow_div_factorial _).mul_left _) (fun n => by fun_prop)
        Metric.isOpen_ball fun n v hv => ?_
      rw [hcoef]
      refine (intervalIntegral.norm_integral_le_of_norm_le_const fun x _ => hbn n x v).trans ?_
      rw [sub_zero, abs_of_pos hpi]
      have : ‖v‖ ≤ ‖u‖ + 1 := by simpa using (Metric.mem_ball.1 hv).le
      calc _ ≤ M * ((A * (‖u‖ + 1)) ^ n / n.factorial) * (2 * π) := by gcongr
        _ = _ := by ring
    have h2 := (h1 u (by simp)).differentiableAt (Metric.isOpen_ball.mem_nhds (by simp))
    exact h2.congr_of_eventuallyEq (.of_forall fun u => (hsum u).tsum_eq.symm)
  -- the double integral
  let F : ℝ × ℝ → ℂ := fun p => m p.2 * (exp (-(e * (w⁻¹ - a p.2) * p.1)) * e)
  have hF : Integrable F ((volume.restrict (Ioi 0)).prod (volume.restrict (Ioc 0 (2 * π)))) := by
    have h1 : Integrable (fun t : ℝ => Real.exp (-η * t)) (volume.restrict (Ioi 0)) :=
      integrableOn_exp_mul_Ioi (by linarith) 0
    have h2 : Integrable (fun _ : ℝ => M) (volume.restrict (Ioc 0 (2 * π))) :=
      integrable_const M
    refine (h1.mul_prod h2).mono' (by fun_prop : Continuous F).aestronglyMeasurable ?_
    have h3 : ∀ᵐ p : ℝ × ℝ ∂((volume.restrict (Ioi 0)).prod (volume.restrict (Ioc 0 (2 * π)))),
        p.1 ∈ Ioi (0 : ℝ) := by
      rw [Measure.prod_restrict]
      exact (ae_restrict_mem (measurableSet_Ioi.prod measurableSet_Ioc)).mono fun p hp => hp.1
    filter_upwards [h3] with p hp
    have hp : 0 < p.1 := hp
    simp only [F]
    rw [norm_mul, norm_mul, he, norm_exp_ofReal_mul_I, mul_one, norm_exp, neg_re, re_mul_ofReal,
      mul_comm]
    gcongr
    · have := mul_le_mul_of_nonneg_right (h p.2) hp.le
      linarith
    · exact hM _
  have hin : ∀ t : ℝ, laplaceIntegrand B θ w t = ∫ x in Ioc 0 (2 * π), F (t, x) := fun t => by
    rw [laplaceIntegrand, hB, ← intervalIntegral.integral_of_le hpi.le]
    simp only []
    rw [← intervalIntegral.integral_const_mul, ← intervalIntegral.integral_mul_const]
    refine intervalIntegral.integral_congr fun x _ => ?_
    simp only [F]
    rw [show -(e * (w⁻¹ - a x) * t) = -(t * e) / w + a x * (t * e) by ring, exp_add]; ring
  refine ⟨hw', B, ⟨hBd.analyticAt 0, .of_forall hsum⟩, fun t _ => hBd.analyticAt _, ?_, ?_⟩
  · exact hF.integral_prod_left.congr (.of_forall fun t => (hin t).symm)
  · simp only [hin]
    rw [integral_integral_swap hF, intervalIntegral.integral_of_le hpi.le]
    congr 1
    refine setIntegral_congr_fun measurableSet_Ioc fun x _ => ?_
    simp only [F]
    have h1 := integral_pow_mul_exp (a := e * (w⁻¹ - a x)) (hη.trans_le (h x)) 0
    simp only [pow_zero, mul_one, Nat.factorial_zero, Nat.cast_one, zero_add, pow_one] at h1
    have he0 : e ≠ 0 := exp_ne_zero _
    have hx : w⁻¹ - a x ≠ 0 := fun h0 => by
      have := h x; rw [h0, mul_zero, zero_re] at this; linarith
    rw [integral_const_mul, integral_mul_const, h1]; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
