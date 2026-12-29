import QOU.Transcendental.MassTheory.Backing.MtowerProductForm.SummableTerm

/-!
# `MtowerProductForm`, step 2 of 8: `hasSum_nodes`

Split from `QOU.Transcendental.MassTheory.Backing.MtowerProductForm` so that each module carries one archimedean step.
The file's overview is in `MtowerProductForm.lean`. Statement and proof unchanged.

Archimedean step: T3 hasSum_nodes
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.Backing.MtowerProductForm
variable {q x : ℂ}

/-- The sum over the radial nodes. -/
theorem hasSum_nodes (x : ℂ) (hq : 1 < ‖q‖) (n : ℕ) :
    HasSum (fun m => term q x n m) ((q - q⁻¹)⁻¹ * ((-1) ^ (n + 1) * x ^ n / (n * qint q n))) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp only [term, Nat.cast_zero, div_zero, zero_mul, mul_zero]; exact hasSum_zero
  have h0 : 0 < ‖q‖ := one_pos.trans hq
  have hq0 : q ≠ 0 := norm_pos_iff.1 h0
  have h1 : ‖q⁻¹ ^ (2 * n)‖ < 1 := by
    rw [norm_pow, norm_inv]
    exact pow_lt_one₀ (inv_nonneg.2 h0.le) (inv_lt_one_of_one_lt₀ hq) (by omega)
  have h2 : ∀ k : ℕ, 0 < k → q ^ k - q⁻¹ ^ k ≠ 0 := fun k hk h3 => by
    have h4 : ‖q ^ k‖ = ‖q⁻¹ ^ k‖ := by rw [sub_eq_zero.1 h3]
    rw [norm_pow, norm_pow, norm_inv] at h4
    have h5 : 1 < ‖q‖ ^ k := one_lt_pow₀ hq hk.ne'
    have h6 : ‖q‖⁻¹ ^ k < 1 := pow_lt_one₀ (inv_nonneg.2 h0.le) (inv_lt_one_of_one_lt₀ hq) hk.ne'
    linarith
  have h3 : q - q⁻¹ ≠ 0 := by simpa using h2 1 one_pos
  have h4 := (hasSum_geometric_of_norm_lt_one h1).mul_left ((-1) ^ (n + 1) * x ^ n / n * q⁻¹ ^ n)
  have h5 : (1 - q⁻¹ ^ (2 * n))⁻¹ = q ^ n * (q ^ n - q⁻¹ ^ n)⁻¹ := by
    have h6 : q ^ n * q⁻¹ ^ n = 1 := by rw [← mul_pow, mul_inv_cancel₀ hq0, one_pow]
    have h7 : q ^ n - q⁻¹ ^ n = q ^ n * (1 - q⁻¹ ^ (2 * n)) := by
      rw [two_mul, pow_add]; linear_combination q⁻¹ ^ n * h6
    rw [h7, mul_inv, mul_inv_cancel_left₀ (pow_ne_zero n hq0)]
  convert h4 using 1
  · refine funext fun m => ?_
    rw [term, mul_pow, ← pow_mul, ← pow_mul, show (2 * m + 1) * n = n + 2 * n * m by ring, pow_add]
    ring
  · rw [h5, qint, inv_pow]
    have h8 := h2 n hn
    have h9 : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
    rw [inv_pow] at h8
    have h10 : q ^ n ≠ 0 := pow_ne_zero n hq0
    rw [div_eq_mul_inv, div_eq_mul_inv, div_eq_mul_inv, mul_inv, mul_inv, inv_inv]
    calc _ = ((q - q⁻¹)⁻¹ * (q - q⁻¹)) * ((-1) ^ (n + 1) * x ^ n * (n : ℂ)⁻¹ * (q ^ n - (q ^ n)⁻¹)⁻¹) := by ring
      _ = ((q ^ n)⁻¹ * q ^ n) * ((-1) ^ (n + 1) * x ^ n * (n : ℂ)⁻¹ * (q ^ n - (q ^ n)⁻¹)⁻¹) := by
        rw [inv_mul_cancel₀ h3, inv_mul_cancel₀ h10]
      _ = _ := by ring

end QOU.Transcendental.MassTheory.Backing.MtowerProductForm
