import QOU.Transcendental.MathlibExt.StateHeight.SinhRatioAverage
import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralCritical
import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelLe
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# The integral of (1 - s/sinh s)/s^2 is log 2

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 integral_log_two
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- `∫₀^∞ (1 − s/sinh s) ds/s² = log 2`. The exponent is critical at `2/3`, and `cos(π/3) = 1/2`. -/
theorem integral_log_two :
    IntegrableOn (fun s : ℝ => ((1 - s / Real.sinh s) / s ^ 2 : ℂ)) (Ioi 0) ∧
      ∫ s in Ioi (0 : ℝ), ((1 - s / Real.sinh s) / s ^ 2 : ℂ) = Real.log 2 := by
  have i0 : IntegrableOn (fun s : ℝ => (1 - s / Real.sinh s) / s ^ 2) (Ioi 0) := by
    refine ((integrable_inv_one_add_sq.const_mul 2).integrableOn).mono'
      (by fun_prop : Measurable fun s : ℝ => (1 - s / Real.sinh s) / s ^ 2).aestronglyMeasurable
      ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun r hr => ?_))
    obtain ⟨h1, h2⟩ := QOU.QCalculus.FigureEightResurgence.kernel_le hr
    rw [Real.norm_of_nonneg h1]; exact h2
  have e0 : (fun s : ℝ => ((1 - s / Real.sinh s) / s ^ 2 : ℂ)) = fun s : ℝ => (((1 - s / Real.sinh s) / s ^ 2 : ℝ) : ℂ) := by
    funext s; push_cast; ring
  have i1 : IntegrableOn (fun s : ℝ => ((1 - s / Real.sinh s) / s ^ 2 : ℂ)) (Ioi 0) := by rw [e0]; exact i0.ofReal
  refine ⟨i1, ?_⟩
  obtain ⟨i2, v2⟩ := QOU.QCalculus.FigureEightResurgence.integral_critical
  obtain ⟨i3, v3⟩ := sinh_ratio_average (z := 2 / 3) (by norm_num) (φ := fun _ => 1) continuous_const
  have pi := Real.pi_pos
  -- the pointwise identity
  have pt : ∀ s ∈ Ioi (0 : ℝ), ((1 - s / Real.sinh s) / s ^ 2 : ℂ) =
      2 / 3 * (∫ t in (0 : ℝ)..1, (1 : ℂ) * (sinh (t * (2 / 3) * s) / Real.sinh s)) -
        (((s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2 : ℝ) : ℂ) := fun s hs => by
    have s0 : (s : ℂ) ≠ 0 := by exact_mod_cast (ne_of_gt hs)
    have S0 : (Real.sinh s : ℂ) ≠ 0 := by exact_mod_cast (Real.sinh_pos_iff.2 hs).ne'
    have d : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => cosh (t * (2 / 3) * s) / (2 / 3 * s) / Real.sinh s)
        (1 * (sinh (t * (2 / 3) * s) / Real.sinh s)) t := fun t _ => by
      have h : HasDerivAt (fun w : ℂ => cosh (w * (2 / 3) * s) / (2 / 3 * s) / Real.sinh s)
          (sinh (t * (2 / 3) * s) * (1 * (2 / 3) * s) / (2 / 3 * s) / Real.sinh s) t :=
        (((((hasDerivAt_id (t : ℂ)).mul_const (2 / 3 : ℂ)).mul_const (s : ℂ)).ccosh).div_const _).div_const _
      refine h.comp_ofReal.congr_deriv ?_
      field_simp
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt d (Continuous.intervalIntegrable (by fun_prop) _ _)]
    push_cast
    rw [show (1 : ℂ) * (2 / 3) * s = 2 * s / 3 by ring, zero_mul, zero_mul, cosh_zero]
    push_cast at S0
    field_simp
    ring
  have i2' : IntegrableOn (fun s : ℝ => (((s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2 : ℝ) : ℂ)) (Ioi 0) :=
    i2.ofReal
  rw [setIntegral_congr_fun measurableSet_Ioi pt, integral_sub (i3.const_mul _) i2', integral_const_mul, v3,
    show ∫ s in Ioi (0 : ℝ), (((s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2 : ℝ) : ℂ) = 0 from
      (integral_ofReal (𝕜 := ℂ) (f := fun s : ℝ => (s * Real.cosh (2 * s / 3) / Real.sinh s - 1) / s ^ 2)).trans
        (by rw [v2]; exact ofReal_zero), sub_zero]
  have d : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => -(3 / 2 * Real.log (Real.cos (Real.pi * t / 3))))
      (Real.pi / 2 * Real.tan (Real.pi * t / 3)) t := fun t ht => by
    rw [uIcc_of_le zero_le_one] at ht
    have c0 : 0 < Real.cos (Real.pi * t / 3) := Real.cos_pos_of_mem_Ioo ⟨by nlinarith [ht.1], by nlinarith [ht.2]⟩
    have h1 : HasDerivAt (fun t : ℝ => Real.pi * t / 3) (Real.pi * 1 / 3) t :=
      ((hasDerivAt_id t).const_mul Real.pi).div_const 3
    refine (((h1.cos).log c0.ne').const_mul (3 / 2)).neg.congr_deriv ?_
    rw [Real.tan_eq_sin_div_cos]; ring
  have cont : ContinuousOn (fun t : ℝ => Real.pi / 2 * Real.tan (Real.pi * t / 3)) (uIcc 0 1) := fun t ht => by
    rw [uIcc_of_le zero_le_one] at ht
    have c0 : 0 < Real.cos (Real.pi * t / 3) := Real.cos_pos_of_mem_Ioo ⟨by nlinarith [ht.1], by nlinarith [ht.2]⟩
    exact (continuousAt_const.mul ((Real.continuousAt_tan.2 c0.ne').comp (f := fun t : ℝ => Real.pi * t / 3)
      (by fun_prop))).continuousWithinAt
  have v := intervalIntegral.integral_eq_sub_of_hasDerivAt d cont.intervalIntegrable
  have e : ∀ t : ℝ, (1 : ℂ) * (Real.pi / 2 * tan (Real.pi * (t * (2 / 3)) / 2)) =
      ((Real.pi / 2 * Real.tan (Real.pi * t / 3) : ℝ) : ℂ) := fun t => by
    push_cast; rw [one_mul]; congr 2; ring
  simp only [e]
  rw [intervalIntegral.integral_ofReal, v, mul_one, mul_zero, zero_div, Real.cos_zero, Real.log_one, Real.cos_pi_div_three,
    one_div, Real.log_inv]
  push_cast; ring

end Complex.StateHeight
