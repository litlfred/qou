import QOU.Transcendental.Observations.QCltEsseenSharp.IntegralSqExpFour

/-! Chain step of `QOU.Transcendental.Observations.QCltEsseenSharp`: `abs_smooth_le`. Statement and proof unchanged. -/

namespace QOU.Observations.QCltEsseenSharp
open MeasureTheory ProbabilityTheory Real Complex Set
open QOU.Observations.QCltEsseenSharpKernel QOU.Observations.QCltEsseenSharpFourier
variable {T : ℝ}
section Fourier
open QOU.Observations.QCltEsseenSmoothing
variable {ν : Measure ℝ}

/-- **The smoothed difference is controlled by the characteristic functions.** If
`‖φ_ν(t) − e^{−t²/2}‖ ≤ C|t|³e^{−t²/4}` on `|t| ≤ T`, then for every `x`,
`|∫ (F_ν − Φ)(x − y) kern T y dy| ≤ 2C/√π`. -/
theorem abs_smooth_le (hT : 0 < T) [IsProbabilityMeasure ν] (hν : Integrable id ν) {C : ℝ}
    (hC : 0 ≤ C) (hψ : ∀ t : ℝ, |t| ≤ T →
      ‖charFun ν t - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4))
    (x : ℝ) : |∫ y, Dlt ν (x - y) * kern T y| ≤ 2 * C / √π := by
  have hπ := Real.pi_pos
  set Δ := Dlt ν with hΔdef
  have hΔi : Integrable Δ := integrable_Dlt hν
  have hΔm : Measurable Δ := measurable_Dlt
  have e1 : ∫ y, Δ (x - y) * kern T y = ∫ z, Δ z * kern T (x - z) := by
    rw [← integral_sub_left_eq_self (fun z => Δ z * kern T (x - z)) volume x]
    simp only [sub_sub_cancel]
  set F : ℝ → ℝ → ℂ := fun z t =>
    (2 * π : ℂ)⁻¹ * (Δ z : ℂ) * (cexp (t * (x - z : ℝ) * I) * (tri T t : ℂ)) with hF
  have e2 : ((∫ z, Δ z * kern T (x - z) : ℝ) : ℂ) = ∫ z, ∫ t, F z t := by
    rw [show ((∫ z, Δ z * kern T (x - z) : ℝ) : ℂ) = ∫ z, ((Δ z * kern T (x - z) : ℝ) : ℂ) from
      integral_ofReal.symm]
    refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
    simp only [hF, integral_const_mul, integral_exp_tri hT]
    push_cast
    field_simp
  have hFi : Integrable (Function.uncurry F) (volume.prod volume) := by
    have hd := ((hΔi.norm.mul_prod (integrable_tri hT)).const_mul (2 * π)⁻¹)
    refine hd.mono' ?_ (Filter.Eventually.of_forall fun p => ?_)
    · have := continuous_tri (T := T)
      refine Measurable.aestronglyMeasurable ?_
      simp only [hF]
      fun_prop
    · simp only [Function.uncurry, hF, norm_mul, norm_inv, norm_real, Real.norm_eq_abs,
        abs_of_nonneg (tri_nonneg _)]
      have : cexp (p.2 * (x - p.1 : ℝ) * I) = cexp ((p.2 * (x - p.1) : ℝ) * I) := by
        push_cast; rfl
      rw [this, norm_exp_ofReal_mul_I]
      have h2 : ‖(2 : ℂ)‖ = 2 := by simp
      rw [h2, abs_of_pos hπ]; apply le_of_eq; ring
  rw [integral_integral_swap hFi] at e2
  have hinner : ∀ t : ℝ, t ≠ 0 → ‖∫ z, F z t‖ ≤ (2 * π)⁻¹ * (C * (t ^ 2 * Real.exp (-t ^ 2 / 4)))
      := by
    intro t ht
    have e3 : ∫ z, F z t = (2 * π : ℂ)⁻¹ * (cexp (t * x * I) * (tri T t : ℂ)) *
        ∫ z : ℝ, (Δ z : ℂ) * cexp ((-t : ℝ) * z * I) := by
      rw [← integral_const_mul]
      refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
      simp only [hF]
      rw [show (t : ℂ) * ((x - z : ℝ) : ℂ) * I = t * x * I + (-t : ℝ) * z * I by push_cast; ring,
        Complex.exp_add]
      ring
    rw [e3, integral_Dlt_mul_exp hν (neg_ne_zero.2 ht)]
    rcases le_or_gt T |t| with htT | htT
    · rw [tri_eq_zero hT htT]; simp only [ofReal_zero, mul_zero, zero_mul, norm_zero]
      positivity
    have hg : charFun (gaussianReal 0 1) (-t) = (Real.exp (-t ^ 2 / 2) : ℂ) := by
      rw [charFun_gaussianReal]; push_cast; ring_nf
    have hb := hψ (-t) (by rw [abs_neg]; exact htT.le)
    simp only [abs_neg, neg_sq] at hb
    rw [← norm_neg, neg_sub] at hb
    rw [norm_mul, norm_mul, norm_mul, norm_div, hg]
    have h2 : ‖(2 * π : ℂ)⁻¹‖ = (2 * π)⁻¹ := by
      rw [show (2 * π : ℂ) = ((2 * π : ℝ) : ℂ) by push_cast; rfl, norm_inv, norm_real,
        Real.norm_of_nonneg (by positivity)]
    have h3 : ‖cexp (t * x * I)‖ = 1 := by
      rw [show (t : ℂ) * x * I = ((t * x : ℝ) : ℂ) * I by push_cast; rfl, norm_exp_ofReal_mul_I]
    have h4 : ‖((-t : ℝ) : ℂ) * I‖ = |t| := by
      rw [norm_mul, Complex.norm_I, mul_one, norm_real, Real.norm_eq_abs, abs_neg]
    rw [h2, h3, h4, norm_real, Real.norm_of_nonneg (tri_nonneg _), one_mul]
    have ht0 : 0 < |t| := abs_pos.2 ht
    have htri := tri_le_one hT t
    have hn0 := norm_nonneg ((Real.exp (-t ^ 2 / 2) : ℂ) - charFun ν (-t))
    rw [mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (by positivity)
    rw [← mul_div_assoc, div_le_iff₀ ht0]
    calc tri T t * ‖(Real.exp (-t ^ 2 / 2) : ℂ) - charFun ν (-t)‖
        ≤ 1 * (C * |t| ^ 3 * Real.exp (-t ^ 2 / 4)) :=
          mul_le_mul htri hb hn0 zero_le_one
      _ = C * (t ^ 2 * Real.exp (-t ^ 2 / 4)) * |t| := by
          rw [← sq_abs t]; ring
  have hne : ∀ᵐ t : ℝ, t ≠ 0 := by
    rw [ae_iff]; simp
  have hgi : Integrable (fun t : ℝ => (2 * π)⁻¹ * (C * (t ^ 2 * Real.exp (-t ^ 2 / 4)))) := by
    have := integrable_sq_mul_exp (s := 2) (by norm_num)
    simp only [show (2 : ℝ) * 2 = 4 by norm_num] at this
    exact (this.const_mul C).const_mul _
  have hfin := norm_integral_le_of_norm_le hgi (hne.mono hinner)
  rw [← e2, integral_const_mul, integral_const_mul, integral_sq_exp_four, norm_real,
    Real.norm_eq_abs, ← e1] at hfin
  refine hfin.trans (le_of_eq ?_)
  have hs := Real.sq_sqrt hπ.le
  have hs0 := Real.sqrt_pos.2 hπ
  field_simp
  rw [hs]; ring

end Fourier
end QOU.Observations.QCltEsseenSharp
