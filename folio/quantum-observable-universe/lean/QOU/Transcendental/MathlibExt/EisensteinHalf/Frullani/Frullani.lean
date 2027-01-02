import QOU.Transcendental.MathlibExt.EisensteinHalf.Frullani.IntegralExpRay

/-!
# Frullani's integral along a ray: `frullani`

A step of `Frullani`.

Archimedean step: T2 frullani
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

/-- **Frullani's integral** along a ray. -/
theorem frullani {b e : ℂ} (hb : b ∈ cutImag) (h0 : 0 < (b * e).re) (h1 : 0 < ((b + I) * e).re) :
    IntegrableOn (fun s : ℝ => (exp (-(b * e * s)) - exp (-((b + I) * e * s))) / s) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), (exp (-(b * e * s)) - exp (-((b + I) * e * s))) / s =
        log (1 + I / b) := by
  have hb0 := (hasDerivAt_log_ray hb le_rfl).2.1
  set m := min (b * e).re ((b + I) * e).re with hm
  have hm0 : 0 < m := lt_min h0 h1
  have hre : ∀ x ∈ Icc (0 : ℝ) 1, m ≤ ((b + I * x) * e).re := fun x hx => by
    have e1 : ((b + I * x) * e).re = (1 - x) * (b * e).re + x * ((b + I) * e).re := by
      simp; ring
    rw [e1]
    nlinarith [min_le_left (b * e).re ((b + I) * e).re, min_le_right (b * e).re ((b + I) * e).re,
      hx.1, hx.2, sub_nonneg.2 hx.2]
  have hpt : ∀ s : ℝ, 0 < s → ∫ x in (0 : ℝ)..1, I * e * exp (-((b + I * x) * e * s)) =
      (exp (-(b * e * s)) - exp (-((b + I) * e * s))) / s := fun s hs => by
    have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hs.ne'
    have h2 : ∀ x ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun x : ℝ => -exp (-((b + I * x) * e * s)) / s)
        (I * e * exp (-((b + I * x) * e * s))) x := fun x _ => by
      have h3 : HasDerivAt (fun x : ℝ => -((b + I * (x : ℂ)) * e * s)) (-(I * e * s)) x := by
        have := ((((hasDerivAt_id x).ofReal_comp.const_mul I).const_add b).mul_const e).mul_const
          (s : ℂ) |>.neg
        simpa [Pi.neg_def] using this
      refine (h3.cexp.neg.div_const (s : ℂ)).congr_deriv ?_
      field_simp
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h2 (by
      exact (by fun_prop : Continuous fun x : ℝ =>
        I * e * exp (-((b + I * x) * e * s))).intervalIntegrable _ _)]
    push_cast; rw [mul_zero, add_zero, mul_one]; ring
  have hint : Integrable (Function.uncurry fun (x : ℝ) (s : ℝ) =>
      I * e * exp (-((b + I * x) * e * s)))
      ((volume.restrict (uIoc 0 1)).prod (volume.restrict (Ioi 0))) := by
    have hg : IntegrableOn (fun s : ℝ => Real.exp (-(m * s))) (Ioi 0) := by
      simpa using integrable_pow_mul_exp hm0 0
    have h1' : Integrable (fun _ : ℝ => ‖e‖) (volume.restrict (uIoc (0 : ℝ) 1)) := by
      rw [uIoc_of_le zero_le_one]; exact integrableOn_const (by simp)
    refine (h1'.mul_prod hg).mono' (by fun_prop : Continuous _).aestronglyMeasurable ?_
    rw [Measure.prod_restrict]
    refine (ae_restrict_mem (measurableSet_uIoc.prod measurableSet_Ioi)).mono fun q hq => ?_
    obtain ⟨hq1, hq2⟩ := hq
    rw [uIoc_of_le zero_le_one] at hq1
    have hq2' : (0 : ℝ) < q.2 := hq2
    show ‖I * e * exp (-((b + I * q.1) * e * q.2))‖ ≤ ‖e‖ * Real.exp (-(m * q.2))
    rw [norm_mul, norm_mul, norm_I, one_mul, norm_exp_ray]
    gcongr
    exact hre _ ⟨hq1.1.le, hq1.2⟩
  have hswap := intervalIntegral_integral_swap (a := 0) (b := 1)
    (f := fun (x : ℝ) (s : ℝ) => I * e * exp (-((b + I * x) * e * s))) hint
  have hright : ∫ s in Ioi (0 : ℝ), ∫ x in (0 : ℝ)..1, I * e * exp (-((b + I * x) * e * s)) =
      ∫ s in Ioi (0 : ℝ), (exp (-(b * e * s)) - exp (-((b + I) * e * s))) / s :=
    setIntegral_congr_fun measurableSet_Ioi fun s hs => hpt s hs
  constructor
  · have h2 := hint.integral_prod_right
    refine IntegrableOn.congr_fun (f := fun s : ℝ =>
      ∫ x in uIoc (0 : ℝ) 1, I * e * exp (-((b + I * x) * e * s))) h2 (fun s hs => ?_)
      measurableSet_Ioi
    have h3 := hpt s hs
    rw [intervalIntegral.integral_of_le zero_le_one] at h3
    simp only
    rw [uIoc_of_le zero_le_one, h3]
  · rw [← hright, ← hswap]
    have he0 : e ≠ 0 := fun h => by simp [h] at h0
    have h2 : ∀ x ∈ uIcc (0 : ℝ) 1, ∫ s in Ioi (0 : ℝ), I * e * exp (-((b + I * x) * e * s)) =
        I / (b + I * x) := fun x hx => by
      rw [uIcc_of_le zero_le_one] at hx
      have h3 := hre x hx
      have h4 : b + I * x ≠ 0 := (hasDerivAt_log_ray hb hx.1).2.2.1
      rw [integral_const_mul, (integral_exp_ray (hm0.trans_le h3)).2]
      field_simp
    rw [intervalIntegral.integral_congr h2]
    have h5 : ∀ x ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun x : ℝ => log (1 + I * x / b))
        (I / (b + I * x)) x := fun x hx => by
      rw [uIcc_of_le zero_le_one] at hx
      exact (hasDerivAt_log_ray hb hx.1).2.2.2.2
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt h5]
    · simp
    · refine ContinuousOn.intervalIntegrable fun x hx => ?_
      rw [uIcc_of_le zero_le_one] at hx
      have h4 : b + I * x ≠ 0 := (hasDerivAt_log_ray hb hx.1).2.2.1
      have h7 : Continuous fun x : ℝ => b + I * (x : ℂ) := by fun_prop
      exact (continuousAt_const.div h7.continuousAt h4).continuousWithinAt

end MathlibExt.EisensteinHalf
