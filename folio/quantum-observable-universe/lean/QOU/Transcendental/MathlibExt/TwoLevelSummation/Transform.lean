import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.GaussKernelAvoids

/-!
# The sum of the square, for a general kernel

The first transform of `phi`, the difference equation of the sum, its expansion, and the Gaussian kernel.

Archimedean step: T2 gaussKernel_kernelNorm
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

open LaplaceKernel

theorem gaussKernel_kernelNorm {ℓ : ℝ} (hℓ : 0 < ℓ) (α A : ℝ) : ∃ C, 0 ≤ C ∧ ∀ w : ℂ, |w.im| ≤ A →
    (gaussKernel hℓ α).kernelNorm w ≤ C := by
  refine ⟨Real.exp ((|α| + A) ^ 2 / (2 * ℓ)) * ∫ s : ℝ, ‖gaussK ℓ s‖, by positivity, fun w hw => ?_⟩
  have e : ∀ s : ℝ, ‖gaussK ℓ ((s : ℂ) + α * Complex.I - w)‖ =
      Real.exp ((α - w.im) ^ 2 / (2 * ℓ)) * ‖gaussK ℓ ((s - w.re : ℝ) : ℂ)‖ := fun s => by
    rw [norm_gaussK, norm_gaussK, mul_left_comm, ← Real.exp_add]
    congr 2
    simp
    ring
  change ∫ s : ℝ, ‖gaussK ℓ ((s : ℂ) + α * Complex.I - w)‖ ≤ _
  simp only [e]
  rw [integral_const_mul, integral_sub_right_eq_self (fun s : ℝ => ‖gaussK ℓ (s : ℂ)‖) w.re]
  refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (by positivity)
  refine div_le_div_of_nonneg_right ?_ (by positivity)
  rw [← sq_abs]
  refine pow_le_pow_left₀ (abs_nonneg _) ?_ 2
  have := abs_sub α w.im
  linarith

end MathlibExt.TwoLevel
