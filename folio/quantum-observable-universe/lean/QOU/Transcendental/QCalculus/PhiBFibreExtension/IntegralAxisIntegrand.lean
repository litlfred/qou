/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisIntegrandBound
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisIntegrandLaurent
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IntegralEqIntegralIoiAddNeg
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IntegralShiftToReal
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineNeZero
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LinePolarParts
import QOU.Transcendental.MathlibExt.FaddeevIntegral.SinhOfRealMulNeZero
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `integral_axisIntegrand`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric
open QOU.MathlibExt.FaddeevPhiBRealIntegral (kernel J phase phiB integrableOn_kernel_Ioi_zero)

namespace Complex.Faddeev

/-- the contour integral on the axis, in terms of the real phase integral -/
theorem integral_axisIntegrand {b c : ℝ} (hb : 0 < b) (hc : 0 < c) (h1 : c * b < Real.pi) (h2 : c * b⁻¹ < Real.pi) (x : ℝ) :
    ∫ t : ℝ, axisIntegrand b x (t + c * I) = -(2 * I) * J b x - I * axisResidue b x * Real.pi := by
  obtain ⟨N, D, hN, hD, hD0, hss, hlau⟩ := axisIntegrand_laurent hb x
  set β := axisResidue b x with hβ
  let R : ℂ → ℂ := fun s => N s / D s + β / (s + I)
  have hI : ∀ s : ℂ, 0 ≤ s.im → s + I ≠ 0 := fun s hs h => by
    have := congrArg im h; simp at this; linarith
  have hDne : ∀ s : ℂ, 0 ≤ s.im → s.im ≤ c → D s ≠ 0 := fun s h0 hsc h => by
    by_cases hs : s = 0
    · rw [hs, hD0] at h; exact one_ne_zero h
    have hbi := inv_pos.2 hb
    have k1 := sinh_ofReal_mul_ne_zero hb hs h0 ((mul_le_mul_of_nonneg_right hsc hb.le).trans_lt h1)
    have k2 := sinh_ofReal_mul_ne_zero hbi hs h0 ((mul_le_mul_of_nonneg_right hsc hbi.le).trans_lt h2)
    have hdiv : s / b = ((b⁻¹ : ℝ) : ℂ) * s := by push_cast; ring
    have := hss s; rw [h, mul_zero, hdiv] at this
    exact mul_ne_zero k1 k2 this
  let U : Set ℂ := {s | D s ≠ 0 ∧ s + I ≠ 0}
  have hU : IsOpen U := (hD.continuous.isOpen_preimage _ isOpen_compl_singleton).inter
    ((continuous_id.add continuous_const).isOpen_preimage _ isOpen_compl_singleton)
  have hRd : DifferentiableOn ℂ R U := fun s hs =>
    (((hN s).div (hD s) hs.1).add ((differentiableAt_const β).div (by fun_prop) hs.2)).differentiableWithinAt
  have hRe : ∀ s : ℂ, 0 ≤ s.im → s.im ≤ c → s ≠ 0 → R s = axisIntegrand b x s - ((s ^ 3)⁻¹ + -(2 * I * x) * (s ^ 2)⁻¹
      + β * (s⁻¹ - (s + I)⁻¹)) := fun s h0 hsc hs => by
    rw [hlau s hs (hDne s h0 hsc) (hI s h0)]; simp only [R]; ring
  obtain ⟨C, X, hff⟩ := axisIntegrand_bound hb x c
  obtain ⟨hint, hshift⟩ := integral_shift_to_real (R := R) (U := U) (c := c)
    (C := C + (1 + ‖-(2 * I * (x:ℂ))‖ + ‖β‖)) (X := max 1 X) hc
    (fun s h0 hsc => ⟨hDne s h0 hsc, hI s h0⟩) hU hRd (fun s h0 hsc hsX => by
      have hr1 : 1 ≤ |s.re| := (le_max_left _ _).trans hsX
      have hs : s ≠ 0 := fun h => by rw [h] at hr1; norm_num at hr1
      have hsn : 0 < ‖s‖ := norm_pos_iff.2 hs
      have hrs : |s.re| ≤ ‖s‖ := abs_re_le_norm s
      have hr2 : 0 < s.re ^ 2 := by rw [← sq_abs]; positivity
      have hle : s.re ^ 2 ≤ ‖s‖ ^ 2 := by rw [← sq_abs]; gcongr
      rw [hRe s h0 hsc hs, add_div]
      refine (norm_sub_le _ _).trans (add_le_add (hff s h0 hsc ((le_max_right _ _).trans hsX)) ?_)
      have p2 : ‖(s ^ 2)⁻¹‖ ≤ (s.re ^ 2)⁻¹ := by rw [norm_inv, norm_pow]; exact inv_anti₀ hr2 hle
      have p3 : ‖(s ^ 3)⁻¹‖ ≤ (s.re ^ 2)⁻¹ := by
        rw [norm_inv, norm_pow]; refine inv_anti₀ hr2 (hle.trans ?_)
        exact pow_le_pow_right₀ (hr1.trans hrs) (by norm_num)
      have p1 : ‖s⁻¹ - (s + I)⁻¹‖ ≤ (s.re ^ 2)⁻¹ := by
        have hsI := hI s h0
        have e : s⁻¹ - (s + I)⁻¹ = I * (s * (s + I))⁻¹ := by field_simp; ring
        rw [e, norm_mul, norm_I, one_mul, norm_inv, norm_mul]
        refine inv_anti₀ hr2 ?_
        have := abs_re_le_norm (s + I); simp at this
        rw [← sq_abs, sq]; gcongr
      calc _ ≤ ‖(s ^ 3)⁻¹‖ + ‖-(2 * I * (x:ℂ))‖ * ‖(s ^ 2)⁻¹‖ + ‖β‖ * ‖s⁻¹ - (s + I)⁻¹‖ := by
            refine (norm_add_le _ _).trans ?_
            rw [norm_mul β]; gcongr; refine (norm_add_le _ _).trans ?_; rw [norm_mul (-(2 * I * (x:ℂ)))]
        _ ≤ (s.re ^ 2)⁻¹ + ‖-(2 * I * (x:ℂ))‖ * (s.re ^ 2)⁻¹ + ‖β‖ * (s.re ^ 2)⁻¹ := by gcongr
        _ = _ := by rw [div_eq_mul_inv]; ring)
  obtain ⟨ip, zp⟩ := line_polar_parts hc (-(2 * I * x)) β
  have e1 : ∫ t : ℝ, axisIntegrand b x (t + c * I) = ∫ t : ℝ, R (t + c * I) := by
    have : ∀ t : ℝ, axisIntegrand b x (t + c * I) = R (t + c * I) + ((((t : ℂ) + c * I) ^ 3)⁻¹ + -(2 * I * x) * (((t : ℂ) + c * I) ^ 2)⁻¹
      + β * (((t : ℂ) + c * I)⁻¹ - ((t : ℂ) + c * I + I)⁻¹)) := fun t => by
      rw [hRe _ (by simpa using hc.le) (by simp) (line_ne_zero hc t)]; ring
    rw [integral_congr_ae (Eventually.of_forall this), integral_add (hint c hc.le le_rfl) ip, zp, add_zero]
  have hRr : Integrable fun t : ℝ => R t := by simpa using hint 0 le_rfl hc.le
  have hk : IntegrableOn (fun t : ℝ => ((kernel b x t : ℝ) : ℂ)) (Ioi 0) := (integrableOn_kernel_Ioi_zero b x hb).ofReal
  have hl : IntegrableOn (fun t : ℝ => (((1 + t ^ 2)⁻¹ : ℝ) : ℂ)) (Ioi 0) := integrable_inv_one_add_sq.ofReal.integrableOn
  rw [e1, hshift, integral_eq_integral_Ioi_add_neg hRr]
  have e2 : ∀ t ∈ Ioi (0:ℝ), R t + R ((-t : ℝ) : ℂ) = -(2 * I) * ((kernel b x t : ℝ) : ℂ) + -(2 * I * β) * (((1 + t ^ 2)⁻¹ : ℝ) : ℂ) := by
    intro t ht
    have ht : 0 < t := ht
    have htc : (t : ℂ) ≠ 0 := ofReal_ne_zero.2 ht.ne'
    have hnt : ((-t : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.2 (neg_ne_zero.2 ht.ne')
    rw [hRe _ (by simp) (by simpa using hc.le) htc, hRe _ (by simp) (by simpa using hc.le) hnt]
    have hI1 := hI (t : ℂ) (by simp)
    have hI2 := hI ((-t : ℝ) : ℂ) (by simp)
    have h1t : (1 + (t:ℂ) ^ 2) ≠ 0 := by
      have : 0 < 1 + t ^ 2 := by positivity
      exact_mod_cast this.ne'
    have hs1 : sinh ((b:ℂ) * t) ≠ 0 := sinh_ofReal_mul_ne_zero hb htc (by simp) (by simpa using Real.pi_pos)
    have hs2 : sinh ((t:ℂ) / b) ≠ 0 := by
      have := sinh_ofReal_mul_ne_zero (inv_pos.2 hb) htc (by simp) (by simpa using Real.pi_pos)
      rwa [show (t:ℂ) / b = ((b⁻¹:ℝ):ℂ) * t by push_cast; ring]
    have f1 : axisIntegrand b x t + axisIntegrand b x ((-t : ℝ) : ℂ) = -(2 * I) * (sin (2 * x * t) / (t * sinh (b * t) * sinh (t / b))) := by
      have a1 : -(2 * I * x * (t:ℂ)) = -((2 * x * t : ℂ) * I) := by ring
      have a2 : -(2 * I * x * ((-t:ℝ):ℂ)) = (2 * x * t : ℂ) * I := by push_cast; ring
      have a3 : (b:ℂ) * ((-t:ℝ):ℂ) = -(b * t) := by push_cast; ring
      have a4 : ((-t:ℝ):ℂ) / b = -(t / b) := by push_cast; ring
      unfold axisIntegrand
      rw [a1, a2, a3, a4, sinh_neg, sinh_neg, sin]
      push_cast
      rw [show -(2 * (x:ℂ) * t) * I = -(2 * x * t * I) by ring]
      generalize exp (-(2 * x * t * I)) = E1
      generalize exp (2 * x * t * I) = E2
      generalize sinh ((b:ℂ) * t) = S1 at hs1 ⊢
      generalize sinh ((t:ℂ) / b) = S2 at hs2 ⊢
      rw [show -(2 * I) * ((E1 - E2) * I / 2 / (t * S1 * S2)) = (E1 - E2) / (t * S1 * S2) by
        linear_combination (-(E1 - E2) / (t * S1 * S2)) * I_sq]
      field_simp
      ring
    have f2 : ((t:ℂ) + I)⁻¹ + (((-t : ℝ) : ℂ) + I)⁻¹ = -(2 * I) * (1 + (t:ℂ) ^ 2)⁻¹ := by
      push_cast at hI2 ⊢
      field_simp
      linear_combination (2 * I) * I_sq
    have k0 : ((kernel b x t : ℝ) : ℂ) = sin (2 * x * t) / (t * sinh (b * t) * sinh (t / b)) - 2 * x / t ^ 2 := by
      unfold kernel; push_cast; ring
    have f3 : ((((-t : ℝ) : ℂ)) ^ 3)⁻¹ = -((t:ℂ) ^ 3)⁻¹ := by push_cast; rw [Odd.neg_pow (by decide), inv_neg]
    have f4 : ((((-t : ℝ) : ℂ)) ^ 2)⁻¹ = ((t:ℂ) ^ 2)⁻¹ := by push_cast; rw [neg_sq]
    have f5 : (((-t : ℝ) : ℂ))⁻¹ = -(t:ℂ)⁻¹ := by push_cast; rw [inv_neg]
    rw [k0, f3, f4, f5]
    push_cast
    push_cast at f1 f2
    linear_combination f1 + β * f2
  rw [setIntegral_congr_fun measurableSet_Ioi e2, integral_add (hk.const_mul _) (hl.const_mul _),
    integral_const_mul, integral_const_mul, integral_complex_ofReal, integral_complex_ofReal, integral_Ioi_inv_one_add_sq]
  simp only [J, Real.arctan_zero]; push_cast; ring

end Complex.Faddeev
