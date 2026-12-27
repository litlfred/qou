import QOU.Transcendental.MathlibExt.TwoLevelSummation.Summable.ThetaKernelKernelNormInt

/-!
# The square of the `q`-Euler series is summable at two levels: `thetaKernel_kernelNorm`

A step of `Summable`.

Archimedean step: T2 thetaKernel_kernelNorm
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory LaplaceKernel
open MathlibExt.QBorel (theta)
open QOU.Core.QPochhammerThetaTerm (tri)

/-- The norm of the kernel is bounded at a fixed relative distance from the spiral of zeros. -/
theorem thetaKernel_kernelNorm {ℓ : ℂ} (hℓ : 0 < ℓ.re) (a : ℂ) {ρ : ℝ} (hρ : 0 < ρ) : ∃ C,
    0 ≤ C ∧ ∀ w : ℂ,
    (∀ n : ℤ, ρ ≤ ‖1 + Complex.exp ℓ ^ n * Complex.exp (a - w)‖) → (thetaKernel hℓ a).kernelNorm w ≤
        C := by
  have h0 := Complex.exp_ne_zero ℓ
  have hP : 1 < ‖Complex.exp ℓ‖ := by rw [Complex.norm_exp]; exact Real.one_lt_exp_iff.2 hℓ
  have hq : ‖(Complex.exp ℓ)⁻¹‖ < 1 := by rw [norm_inv]; exact inv_lt_one_of_one_lt₀ hP
  set K : Set ℂ := (Set.Icc 0 ℓ.re ×ℂ Set.Icc (-Real.pi) Real.pi) ∩
    {u | ∀ n : ℤ, ρ ≤ ‖1 + Complex.exp ℓ ^ n * Complex.exp u‖} with hK
  have hKc : IsCompact K := by
    refine (isCompact_Icc.reProdIm isCompact_Icc).inter_right ?_
    rw [Set.setOf_forall]
    exact isClosed_iInter fun n => isClosed_le continuous_const (by fun_prop)
  have hne : ∀ u ∈ K, theta (Complex.exp ℓ)⁻¹ (Complex.exp u) ≠ 0 := fun u hu => by
    refine theta_ne_zero (inv_ne_zero h0) hq (Complex.exp_ne_zero _) fun n hn => ?_
    have := hu.2 n
    rw [hn, inv_zpow, mul_neg, mul_inv_cancel₀ (zpow_ne_zero _ h0), add_neg_cancel,
        norm_zero] at this
    linarith
  obtain ⟨M, hM⟩ := hKc.exists_bound_of_continuousOn
    ((differentiable_theta_exp hℓ).continuous.continuousOn.inv₀ hne)
  set R := Real.exp ℓ.re with hR
  have hR1 : 1 ≤ R := Real.one_le_exp hℓ.le
  have hs := summable_theta_bound hℓ R hR1
  refine ⟨(∑' k : ℤ, ‖(Complex.exp ℓ)⁻¹‖ ^ tri k * (R ^ k + R⁻¹ ^ k)) *
      |M|, by positivity, fun w hw => ?_⟩
  -- move `w` to the fundamental annulus
  obtain ⟨n, hn1, hn2⟩ := exists_mem_Ico_zpow (Real.exp_pos (a - w).re) (Real.one_lt_exp_iff.2 hℓ)
  have hz : ∀ m : ℤ, Real.exp ℓ.re ^ m = Real.exp (ℓ.re * m) := fun m => by
    rw [Real.exp_mul, Real.rpow_intCast]
  rw [hz, Real.exp_le_exp] at hn1
  rw [hz, Real.exp_lt_exp] at hn2
  push_cast at hn2
  set u := Complex.log (Complex.exp (a - (w + n * ℓ))) with hu
  have hue : Complex.exp u = Complex.exp (a - (w + n * ℓ)) :=
      Complex.exp_log (Complex.exp_ne_zero _)
  have hre : u.re = (a - w).re - n * ℓ.re := by
    rw [hu, Complex.log_re, Complex.norm_exp, Real.log_exp]; simp; ring
  have huK : u ∈ K := by
    refine ⟨⟨⟨by rw [hre]; linarith, by rw [hre]; linarith⟩, (Complex.neg_pi_lt_log_im _).le,
      Complex.log_im_le_pi _⟩, fun m => ?_⟩
    have := hw (m - n)
    rw [hue, show a - (w + n * ℓ) = (a - w) - n * ℓ by ring, Complex.exp_sub, Complex.exp_int_mul]
    rwa [zpow_sub₀ h0, div_mul_eq_mul_div, ← mul_div_assoc'] at this
  have hb : ∀ k : ℤ, ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - (w + n * ℓ))))⁻¹‖ ≤
      ‖(Complex.exp ℓ)⁻¹‖ ^ tri k * (R ^ k + R⁻¹ ^ k) * |M| := fun k => by
    rw [show a + k * ℓ - (w + n * ℓ) = a - (w + n * ℓ) + k *
        ℓ by ring, Complex.exp_add, ← hue, ← Complex.exp_add,
      inv_theta_shift hℓ, norm_mul, norm_mul, norm_zpow, norm_zpow]
    refine mul_le_mul (mul_le_mul_of_nonneg_left
        (zpow_le_add (norm_pos_iff.2 (Complex.exp_ne_zero _)) (Real.exp_pos _) ?_ k)
      (by positivity)) ((hM u huK).trans (le_abs_self M)) (norm_nonneg _) (by positivity)
    rw [Complex.norm_exp, Real.log_exp, Real.log_exp, Complex.neg_re, abs_neg, hre, abs_le]
    constructor <;> linarith
  rw [← thetaKernel_kernelNorm_int hℓ a w n, ← tsum_mul_right]
  have hs' := hs.mul_right |M|
  have hi : Integrable
      (fun k : ℤ => ‖(theta (Complex.exp ℓ)⁻¹ (Complex.exp (a + k * ℓ - (w + n * ℓ))))⁻¹‖)
      Measure.count := by
    rw [integrable_count_iff]
    exact Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
        (fun k => by rw [norm_norm]; exact hb k) hs'
  change ∫ k : ℤ, ‖(theta (Complex.exp ℓ)⁻¹
      (Complex.exp (a + k * ℓ - (w + n * ℓ))))⁻¹‖ ∂Measure.count ≤ _
  rw [integral_countable' hi]
  simp only [Measure.real, Measure.count_singleton, ENNReal.toReal_one, one_smul]
  exact Summable.tsum_le_tsum hb ((integrable_count_iff.1 hi).of_norm) hs'

end MathlibExt.TwoLevel
