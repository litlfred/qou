import QOU.Transcendental.MathlibExt.TwoLevelSummation.Transform.NormOneSubLe

/-!
# The sum of the square, for a general kernel: `gaussKernel_avoids`

A step of `Transform`.

Archimedean step: T2 gaussKernel_avoids
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology MeasureTheory

open LaplaceKernel

theorem gaussKernel_avoids {ℓ : ℝ} (hℓ : 0 < ℓ) {α : ℝ} (hα : ∀ n : ℤ, α ≠ n * Real.pi) :
    (gaussKernel hℓ α).Avoids := by
  have key : Complex.exp (α * Complex.I) ^ 2 ≠ 1 := fun h => by
    rw [← Complex.exp_nat_mul, Complex.exp_eq_one_iff] at h
    obtain ⟨n, hn⟩ := h
    refine hα n ?_
    have h2 : ((2 * α : ℝ) : ℂ) * Complex.I = ((n * (2 * Real.pi) : ℝ) : ℂ) * Complex.I := by
      push_cast at hn ⊢; linear_combination hn
    have := Complex.ofReal_injective (mul_right_cancel₀ Complex.I_ne_zero h2)
    linarith
  set c := Complex.exp (α * Complex.I) with hc
  have hc1 : c ≠ 1 := fun h => key (by rw [h, one_pow])
  have hn : ‖c‖ = 1 := Complex.norm_exp_ofReal_mul_I α
  have hω : ∀ s : ℝ, Complex.exp ((gaussKernel hℓ α).ω s) = (Real.exp s : ℂ) * c := fun s => by
    change Complex.exp ((s : ℂ) + α * Complex.I) = _
    rw [Complex.exp_add, Complex.ofReal_exp]
  have h1 := norm_pos_iff.2 (sub_ne_zero.2 hc1.symm)
  have h2 := norm_pos_iff.2 (sub_ne_zero.2 key.symm)
  refine Avoids.of_lower (δ := min (‖1 - c‖ / 2) (‖1 - c ^ 2‖ / 2)) (by positivity)
    (fun s => (min_le_left _ _).trans ?_) fun s => (min_le_right _ _).trans ?_
  · rw [hω]; exact norm_one_sub_le hn (Real.exp_pos s).le
  · rw [hω, show ((Real.exp s : ℂ) * c) ^ 2 / Complex.exp (gaussKernel hℓ α).ℓ =
      ((Real.exp s ^ 2 / Real.exp ℓ : ℝ) : ℂ) * c ^ 2 by
        change _ / Complex.exp (ℓ : ℂ) = _
        push_cast; ring]
    exact norm_one_sub_le (by rw [norm_pow, hn, one_pow]) (by positivity)

end MathlibExt.TwoLevel
