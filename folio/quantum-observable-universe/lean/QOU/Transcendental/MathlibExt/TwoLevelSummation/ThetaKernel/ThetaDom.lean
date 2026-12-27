import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.ZpowLeAdd

/-!
# The theta kernel on a spiral: `theta_dom`

A step of `ThetaKernel`.

Archimedean step: T2 theta_dom
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

/-- A summable bound near `w`. -/
theorem theta_dom {ℓ : ℂ} (hℓ : 0 < ℓ.re) (a w : ℂ)
    (hw : theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)) ≠ 0) :
    ∃ ε > 0, ∃ b : ℤ → ℝ, Integrable b Measure.count ∧ ∀ k : ℤ, ∀ v ∈ Metric.ball w ε,
      ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - v)))⁻¹‖ ≤ b k := by
  have hc : ContinuousAt (fun v => ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - v)))⁻¹‖) w :=
    (((differentiable_theta_exp hℓ).continuous.comp
        (continuous_const.sub continuous_id)).continuousAt.inv₀
      hw).norm
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.1 hc 1 one_pos
  set A := ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)))⁻¹‖ + 1 with hA
  set R := Real.exp (|(a - w).re| + 1) with hR
  refine ⟨min δ 1, lt_min hδ one_pos, fun k => ‖(Complex.exp ℓ)⁻¹‖ ^ tri k * (R ^ k + R⁻¹ ^ k) * A,
      ?_,
    fun k v hv => ?_⟩
  · refine (integrable_count_iff (α := ℤ)).2 ?_
    exact ((summable_theta_bound hℓ R (Real.one_le_exp (by positivity))).mul_right A).norm
  · have h1 : dist v w < δ := lt_of_lt_of_le hv (min_le_left _ _)
    have h2 : dist v w < 1 := lt_of_lt_of_le hv (min_le_right _ _)
    have h3 := (abs_lt.1 (h h1)).2
    have h4 : |(v - w).re| < 1 := (Complex.abs_re_le_norm _).trans_lt (by rwa [← dist_eq_norm])
    have h5 : |(a - v).re| ≤ |(a - w).re| + 1 := by
      have := abs_add_le (a - w).re (-(v - w).re)
      rw [abs_neg, show (a - w).re + -(v - w).re = (a - v).re by simp] at this
      linarith
    have h6 := abs_le.1 h5
    rw [show a + k * ℓ - v = a - v + k *
        ℓ by ring, inv_theta_shift hℓ, norm_mul, norm_mul, norm_zpow, norm_zpow]
    refine mul_le_mul (mul_le_mul_of_nonneg_left
        (zpow_le_add (norm_pos_iff.2 (Complex.exp_ne_zero _)) (Real.exp_pos _) ?_ k)
      (by positivity))
      (by linarith) (norm_nonneg _)
          (by have := Real.exp_pos (|(a - w).re| + 1); rw [hR]; positivity)
    rw [Complex.norm_exp, Real.log_exp, Real.log_exp, Complex.neg_re, abs_neg]; exact h5

end MathlibExt.TwoLevel
