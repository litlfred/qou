import QOU.Transcendental.MathlibExt.MedianSum.Binom.RemSmall

/-!
# The binomial series of `(1 - x)^p` and its remainder: `rem_ray`

A step of `Binom`.

Archimedean step: T2 rem_ray
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

theorem rem_ray {p : ℝ} {ℓ : ℕ} (hp : |p| ≤ ℓ) {δ : ℝ} (hδ : 0 < δ) (hδ1 : δ ≤ 1) :
    ∃ C, 0 ≤ C ∧ ∀ x : ℂ, δ ≤ ‖1 - x‖ → ‖rem p ℓ x‖ ≤ C * ‖x‖ ^ ℓ := by
  obtain ⟨C, hC, h⟩ := rem_small p ℓ
  set S := ∑ j ∈ Finset.range ℓ, ‖bc p j‖ * 2 ^ ℓ with hS
  have hS0 : 0 ≤ S := Finset.sum_nonneg fun j _ => by positivity
  set D := (δ⁻¹ * 3) ^ ℓ with hD
  have hD0 : 0 ≤ D := by positivity
  refine ⟨C + (D + S), by positivity, fun x hx => ?_⟩
  have hx0 : 0 ≤ ‖x‖ ^ ℓ := by positivity
  rcases le_or_gt ‖x‖ (1 / 2) with h1 | h1
  · exact (h x h1).trans (mul_le_mul_of_nonneg_right (by linarith) hx0)
  · have h2 : ‖1 - x‖ ≤ 3 * ‖x‖ := by
      have := norm_sub_le 1 x
      rw [norm_one] at this; linarith
    have h3 := norm_cpow_bound hδ hδ1 (Y := 3 * ‖x‖) (by linarith) hx h2 p
    have hd : 1 ≤ δ⁻¹ := (one_le_inv₀ hδ).2 hδ1
    have h4 : (δ⁻¹ * (3 * ‖x‖)) ^ |p| ≤ D * ‖x‖ ^ ℓ := by
      rw [hD, ← mul_pow, ← Real.rpow_natCast, ← mul_assoc]
      exact Real.rpow_le_rpow_of_exponent_le (by nlinarith) hp
    have h5 : ‖∑ j ∈ Finset.range ℓ, bc p j * x ^ j‖ ≤ S * ‖x‖ ^ ℓ := by
      rw [hS, Finset.sum_mul]
      refine norm_sum_le_of_le _ fun j hj => ?_
      rw [norm_mul, norm_pow, mul_assoc, ← mul_pow]
      refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
      calc ‖x‖ ^ j ≤ (2 * ‖x‖) ^ j :=
            pow_le_pow_left₀ (norm_nonneg x) (by linarith [norm_nonneg x]) j
        _ ≤ (2 * ‖x‖) ^ ℓ := pow_le_pow_right₀ (by linarith) (Finset.mem_range.1 hj).le
    have h6 : ‖rem p ℓ x‖ ≤ D * ‖x‖ ^ ℓ + S * ‖x‖ ^ ℓ :=
      (norm_sub_le _ _).trans (add_le_add (h3.trans h4) h5)
    refine h6.trans ?_
    rw [← add_mul]
    exact mul_le_mul_of_nonneg_right (by linarith) hx0

end MathlibExt.MedianSum
