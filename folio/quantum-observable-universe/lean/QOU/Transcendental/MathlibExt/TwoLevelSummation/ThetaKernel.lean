import QOU.Transcendental.MathlibExt.TwoLevelSummation.ThetaKernel.ThetaDom

/-!
# The theta kernel on a spiral

The kernel `1/θ` of the discrete `q`-Laplace transform, on `λ p^ℤ` with the counting measure.

Archimedean step: T2 integral_inv_theta
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open MeasureTheory Filter Topology MathlibExt.QBorel
open MathlibExt.QEulerSeries (pochInf_ne_zero)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiThetaTerm_summable
    norm_jacobiThetaTerm)
open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri tri_sub_one)

/-- The kernel has total mass one. -/
theorem integral_inv_theta {ℓ : ℂ} (hℓ : 0 < ℓ.re) (a w : ℂ)
    (hw : theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)) ≠ 0) :
    ∫ k : ℤ, (theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - w)))⁻¹ ∂Measure.count = 1 := by
  have e : ∀ k : ℤ, (theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - w)))⁻¹ =
      jacobiThetaTerm (-Complex.exp (-(a - w))) (Complex.exp ℓ)⁻¹ k *
        (theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)))⁻¹ := fun k => by
    rw [show a + k * ℓ - w = a - w + k * ℓ by ring, inv_theta_shift hℓ, jacobiThetaTerm,
      neg_eq_neg_one_mul (Complex.exp _), mul_zpow]
    have : ((-1 : ℂ) ^ k) * (-1) ^ k = 1 := by rw [← mul_zpow]; simp
    linear_combination (-(Complex.exp ℓ)⁻¹ ^ tri k * Complex.exp (-(a - w)) ^ k *
      (theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)))⁻¹) * this
  have hi : Integrable (fun k : ℤ => (theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - w)))⁻¹)
      Measure.count := by
    obtain ⟨ε, hε, b, hb, h⟩ := theta_dom hℓ a w hw
    exact hb.mono' measurable_from_top.aestronglyMeasurable
      (.of_forall fun k => h k w (Metric.mem_ball_self hε))
  rw [integral_countable' hi]
  simp only [Measure.real, Measure.count_singleton, ENNReal.toReal_one, one_smul, e]
  rw [tsum_mul_right]
  -- the sum is the theta function, in the opposite order
  have h1 : ∑' k : ℤ, jacobiThetaTerm (-Complex.exp (-(a - w))) (Complex.exp ℓ)⁻¹ k =
      theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)) := by
    rw [theta, jacobiTheta, ← (Equiv.neg ℤ).tsum_eq]
    refine tsum_congr fun k => ?_
    have hq0 : (Complex.exp ℓ)⁻¹ ≠ 0 := inv_ne_zero (Complex.exp_ne_zero _)
    have ht : tri (-k) = tri k - k := by
      have h1 := two_mul_tri (-k); have h2 := two_mul_tri k
      have : 2 * tri (-k) = 2 * (tri k - k) := by rw [mul_sub, h1, h2]; ring
      omega
    have hx := Complex.exp_ne_zero (a - w)
    have h3 : ((-Complex.exp (-(a - w))) ^ (-k) : ℂ) = (-Complex.exp (a - w)) ^ k := by
      rw [Complex.exp_neg, zpow_neg, ← inv_zpow, inv_neg, inv_inv]
    have h4 : ((-1 : ℂ) ^ (-k)) = (-1) ^ k := by rw [zpow_neg, ← inv_zpow, inv_neg, inv_one]
    rw [Equiv.neg_apply, jacobiThetaTerm, jacobiThetaTerm, ht, zpow_sub₀ hq0, div_zpow, h3, h4]
    ring
  rw [h1, mul_inv_cancel₀ hw]

/-- **The discrete Laplace kernel** on the spiral `λ p^ℤ`, `λ = e^a`, `p = e^ℓ`. -/
noncomputable def thetaKernel {ℓ : ℂ} (hℓ : 0 < ℓ.re) (a : ℂ) :
    LaplaceKernel ℤ Measure.count where
  ℓ := ℓ
  K u := (theta (Complex.exp ℓ)⁻¹ (Complex.exp u))⁻¹
  ω k := a + k * ℓ
  D := {w | theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w)) ≠ 0}
  τ := MeasurableEquiv.addRight 1
  τ_mp := measurePreserving_int_add 1
  ω_meas := measurable_from_top
  ω_τ k := by simp; ring
  K_meas := (differentiable_theta_exp hℓ).continuous.measurable.inv
  K_add u := by
    have h := inv_theta_shift hℓ u 1
    have e : tri 1 = 1 := rfl
    rw [e, Int.cast_one, one_mul, zpow_one, zpow_one] at h
    rw [h, neg_add, Complex.exp_add, Complex.exp_neg ℓ]
    ring
  D_open := isOpen_ne_fun ((differentiable_theta_exp hℓ).continuous.comp (by fun_prop))
      continuous_const
  D_add w hw n := by
    have h := inv_theta_shift hℓ (a - w) (-n)
    have h2 : (theta (Complex.exp ℓ)⁻¹ (Complex.exp (a - w + (-n : ℤ) * ℓ)))⁻¹ ≠ 0 := by
      rw [h]
      exact mul_ne_zero (mul_ne_zero (zpow_ne_zero _ (inv_ne_zero (Complex.exp_ne_zero _)))
        (zpow_ne_zero _ (Complex.exp_ne_zero _))) (inv_ne_zero hw)
    rw [show a - w + (-n : ℤ) * ℓ = a - (w + n * ℓ) by push_cast; ring] at h2
    exact inv_eq_zero.not.1 h2
  ω_mem k := by
    have hq0 : (Complex.exp ℓ)⁻¹ ≠ 0 := inv_ne_zero (Complex.exp_ne_zero _)
    have hn : 0 < ‖(Complex.exp ℓ)⁻¹‖ := norm_pos_iff.2 hq0
    have hq : ‖(Complex.exp ℓ)⁻¹‖ < 1 := by
      rw [← Complex.exp_neg, Complex.norm_exp, Real.exp_lt_one_iff]; simpa
    refine theta_ne_zero hq0 hq (Complex.exp_ne_zero _) fun n hn' => ?_
    rw [show a - (a + k * ℓ) = (k : ℂ) * -ℓ by ring, Complex.exp_int_mul, Complex.exp_neg] at hn'
    have h1 := congrArg norm hn'
    rw [norm_neg, norm_zpow, norm_zpow] at h1
    have h2 := zpow_right_injective₀ hn hq.ne h1
    rw [h2] at hn'
    have h3 := zpow_ne_zero n hq0
    exact h3 (by linear_combination hn' / 2)
  K_diff w hw k := by
    have h1 : theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - w)) ≠ 0 := by
      refine inv_eq_zero.not.1 ?_
      rw [show a + k * ℓ - w = a - w + k * ℓ by ring, inv_theta_shift hℓ]
      exact mul_ne_zero (mul_ne_zero (zpow_ne_zero _ (inv_ne_zero (Complex.exp_ne_zero _)))
        (zpow_ne_zero _ (Complex.exp_ne_zero _))) (inv_ne_zero hw)
    exact ((differentiable_theta_exp hℓ) _).inv h1
  integral_K w hw := integral_inv_theta hℓ a w hw
  dom w hw := theta_dom hℓ a w hw
  bdd := by
    refine ⟨∫ s : ℤ, ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (s * ℓ)))⁻¹‖ ∂Measure.count,
        fun t => le_of_eq ?_⟩
    rw [← (measurePreserving_int_add (-t)).integral_comp'
      (g := fun s : ℤ => ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (s * ℓ)))⁻¹‖)]
    refine integral_congr_ae (.of_forall fun s => ?_)
    simp only [MeasurableEquiv.coe_addRight]
    congr 4; push_cast; ring

end MathlibExt.TwoLevel
