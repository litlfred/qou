import QOU.Transcendental.MassTheory.CrewPartialTheta.LaplaceTerm.NormCpowNegLe

/-!
# Resurgence of partial theta series: one term of the Laplace integral: `laplace_parts`

A step of `LaplaceTerm`.

Archimedean step: T2 laplace_parts
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- Integration by parts for one term of the Laplace integral. -/
theorem laplace_parts {a v : ℂ} (ha : 0 < a.re) {c : ℝ} (hc : 0 < c)
    (hv : ∀ t : ℝ, 0 ≤ t → c ≤ ‖1 - t * v‖ ∧ 1 - t * v ∈ slitPlane) :
    IntegrableOn (fun t : ℝ => exp (-(a * t)) * (1 - t * v) ^ ((-(3 / 2) : ℝ) : ℂ)) (Ioi 0) ∧
    IntegrableOn (fun t : ℝ => exp (-(a * t)) * (1 - t * v) ^ ((-(5 / 2) : ℝ) : ℂ)) (Ioi 0) ∧
    a * ∫ t in Ioi (0 : ℝ), exp (-(a * t)) * (1 - t * v) ^ ((-(3 / 2) : ℝ) : ℂ) =
      1 + 3 / 2 * v * ∫ t in Ioi (0 : ℝ), exp (-(a * t)) * (1 - t * v) ^ ((-(5 / 2) : ℝ) : ℂ) := by
  have hI : ∀ q : ℝ, 0 ≤ q →
      IntegrableOn (fun t : ℝ => exp (-(a * t)) * (1 - t * v) ^ ((-q : ℝ) : ℂ)) (Ioi 0) := fun q hq
          => by
    have h1 := integrable_exp_mul_pow ha 0
    simp only [pow_zero, mul_one] at h1
    refine (h1.mul_const _).norm.mono' (g := fun t : ℝ => ‖exp (-(a * t)) * ((c ^ (-q) : ℝ) : ℂ)‖)
      ?_ ?_
    · refine ContinuousOn.aestronglyMeasurable (fun t ht => ?_) measurableSet_Ioi
      have ht' : (0 : ℝ) ≤ t := le_of_lt ht
      exact (ContinuousAt.mul (by fun_prop)
        (ContinuousAt.cpow (f := fun t : ℝ => 1 - (t : ℂ) * v) (by fun_prop) continuousAt_const
          (hv t ht').2)).continuousWithinAt
    · refine (ae_restrict_mem measurableSet_Ioi).mono fun t ht => ?_
      have ht' : (0 : ℝ) ≤ t := le_of_lt ht
      beta_reduce
      rw [norm_mul, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
      gcongr
      exact norm_cpow_neg_le hc (hv t ht').1 hq
  have h3 := hI (3 / 2) (by norm_num)
  have h5 := hI (5 / 2) (by norm_num)
  refine ⟨h3, h5, ?_⟩
  have hd : ∀ t ∈ Ici (0 : ℝ), HasDerivAt
      (fun t : ℝ => -(exp (-(a * t)) * (1 - t * v) ^ ((-(3 / 2) : ℝ) : ℂ)))
      (a * (exp (-(a * t)) * (1 - t * v) ^ ((-(3 / 2) : ℝ) : ℂ)) -
        3 / 2 * v * (exp (-(a * t)) * (1 - t * v) ^ ((-(5 / 2) : ℝ) : ℂ))) t := fun t ht => by
    have e0 : HasDerivAt (fun t : ℝ => (t : ℂ)) 1 t := hasDerivAt_id t |>.ofReal_comp
    have e1 : HasDerivAt (fun t : ℝ => exp (-(a * t))) (exp (-(a * t)) * -(a * 1)) t :=
      ((e0.const_mul a).neg).cexp
    have e2 : HasDerivAt (fun z : ℂ => 1 - z * v) (-(1 * v)) (t : ℂ) :=
      ((hasDerivAt_id (t : ℂ)).mul_const v).const_sub 1
    have e3 := (e2.cpow_const (c := ((-(3 / 2) : ℝ) : ℂ)) (hv t ht).2).comp_ofReal
    refine (e1.mul e3).neg.congr_deriv ?_
    have : ((-(3 / 2) : ℝ) : ℂ) - 1 = ((-(5 / 2) : ℝ) : ℂ) := by push_cast; ring
    rw [this]; push_cast; ring
  have hlim : Tendsto (fun t : ℝ => -(exp (-(a * t)) * (1 - t * v) ^ ((-(3 / 2) : ℝ) : ℂ))) atTop
      (𝓝 0) := by
    have h0 : Tendsto (fun t : ℝ => Real.exp (-(a.re * t)) * c ^ (-(3 / 2) : ℝ)) atTop (𝓝 0) := by
      have := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
        (tendsto_id.const_mul_atTop ha)).mul_const (c ^ (-(3 / 2) : ℝ))
      simpa using this
    refine squeeze_zero_norm' ((eventually_ge_atTop 0).mono fun t ht => ?_) h0
    rw [norm_neg, norm_mul, norm_exp]
    have : (-(a * t)).re = -(a.re * t) := by simp
    rw [this]
    gcongr
    exact norm_cpow_neg_le hc (hv t ht).1 (by norm_num)
  have hint := integral_Ioi_of_hasDerivAt_of_tendsto' hd
    ((h3.const_mul a).sub (h5.const_mul (3 / 2 * v))) hlim
  rw [integral_sub (h3.const_mul a) (h5.const_mul (3 / 2 * v)), integral_const_mul,
    integral_const_mul] at hint
  simp only [ofReal_zero, mul_zero, neg_zero, exp_zero, zero_mul, sub_zero, one_cpow, mul_one,
    sub_neg_eq_add, zero_add] at hint
  linear_combination hint

end MathlibExt.PartialTheta
