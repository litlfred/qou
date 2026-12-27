import QOU.Transcendental.MathlibExt.EisensteinHalf.Reflect.HasSumDivisor

/-!
# The jump of the double series: `hasSum_coth`

A step of `Reflect`.

Archimedean step: T2 hasSum_coth
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

/-- The partial fractions of `π coth(πy)`. -/
theorem hasSum_coth {y : ℂ} (hy : 0 < y.re) :
    HasSum (fun n : ℕ => 2 * y / (y ^ 2 + (n + 1) ^ 2))
      (Real.pi + 2 * Real.pi / (exp (2 * Real.pi * y) - 1) - 1 / y) := by
  have hy0 : y ≠ 0 := fun h => by simp [h] at hy
  have hn : ∀ n : ℕ, y ^ 2 + ((n : ℂ) + 1) ^ 2 ≠ 0 := fun n h => by
    have h1 : (y + I * (n + 1)) * (y - I * (n + 1)) = 0 := by
      linear_combination h - ((n : ℂ) + 1) ^ 2 * I_sq
    rcases mul_eq_zero.1 h1 with h2 | h2
    · have := congrArg re h2; simp at this; linarith
    · have := congrArg re h2; simp at this; linarith
  have hs : Summable fun n : ℕ => 2 * y / (y ^ 2 + (n + 1) ^ 2) := by
    have h1 : Summable fun n : ℕ => 1 / ((n : ℝ) + 1) ^ 2 := by
      have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 one_lt_two)
      exact this.congr fun n => by push_cast; rfl
    refine Summable.of_norm_bounded_eventually_nat (h1.mul_left (2 * ‖2 * y‖)) ?_
    obtain ⟨N, hN⟩ := exists_nat_ge (2 * ‖y‖)
    filter_upwards [eventually_ge_atTop N] with n hnN
    have h2 : 2 * ‖y‖ ≤ (n : ℝ) + 1 := by
      have : (N : ℝ) ≤ n := by exact_mod_cast hnN
      linarith
    have h3 : ((n : ℝ) + 1) ^ 2 / 2 ≤ ‖y ^ 2 + ((n : ℂ) + 1) ^ 2‖ := by
      have h4 := norm_sub_norm_le (((n : ℂ) + 1) ^ 2) (-y ^ 2)
      rw [norm_neg, norm_pow, norm_pow, show ((n : ℂ) + 1) = ((n + 1 : ℝ) : ℂ) by push_cast; rfl,
        Complex.norm_real, Real.norm_of_nonneg (by positivity)] at h4
      have h5 : ‖y‖ ^ 2 ≤ ((n : ℝ) + 1) ^ 2 / 4 := by nlinarith [norm_nonneg y]
      push_cast at h4
      rw [sub_neg_eq_add, add_comm (((n : ℂ) + 1) ^ 2)] at h4
      nlinarith
    rw [norm_div]
    calc _ ≤ ‖2 * y‖ / (((n : ℝ) + 1) ^ 2 / 2) := by gcongr
      _ = _ := by field_simp
  have hz : I * y ∈ integerComplement := by
    rintro ⟨n, h⟩
    have := congrArg im h
    simp at this; exact hy.ne this
  have h1 := cot_series_rep' hz
  have h2 := cot_pi_eq_exp_ratio (I * y)
  have h3 : exp (2 * Real.pi * I * (I * y)) = (exp (2 * Real.pi * y))⁻¹ := by
    rw [← exp_neg]; congr 1; linear_combination 2 * Real.pi * y * I_sq
  have h4 : exp (2 * Real.pi * y) - 1 ≠ 0 := fun h => by
    have h5 := congrArg norm (sub_eq_zero.1 h)
    rw [norm_exp, norm_one, Real.exp_eq_one_iff] at h5
    have : (2 * Real.pi * y : ℂ).re = 2 * Real.pi * y.re := by simp
    rw [this] at h5
    exact (mul_pos (mul_pos two_pos Real.pi_pos) hy).ne' h5
  have h6 := exp_ne_zero (2 * Real.pi * y)
  have h7 : ∑' n : ℕ, 2 * y / (y ^ 2 + (n + 1) ^ 2) =
      Real.pi + 2 * Real.pi / (exp (2 * Real.pi * y) - 1) - 1 / y := by
    have h8 : ∀ n : ℕ, 1 / (I * y - (n + 1)) + 1 / (I * y + (n + 1)) =
        -I * (2 * y / (y ^ 2 + (n + 1) ^ 2)) := fun n => by
      have e1 : (I * y - (n + 1)) * (I * y + (n + 1)) = -(y ^ 2 + (n + 1) ^ 2) := by
        linear_combination y ^ 2 * I_sq
      have e2 : (I * y - ((n : ℂ) + 1)) ≠ 0 := fun h => hn n (by
        rw [h, zero_mul] at e1; linear_combination e1)
      have e3 : (I * y + ((n : ℂ) + 1)) ≠ 0 := fun h => hn n (by
        rw [h, mul_zero] at e1; linear_combination e1)
      rw [div_add_div _ _ e2 e3, e1]
      have := hn n
      field_simp
      ring
    rw [tsum_congr h8, tsum_mul_left, h2, h3] at h1
    set S := ∑' n : ℕ, 2 * y / (y ^ 2 + ((n : ℂ) + 1) ^ 2)
    have h9 : S = I * (-I * S) := by linear_combination S * I_sq
    rw [h9, ← h1]
    set q := exp (2 * Real.pi * y)
    have h10 : 1 - q⁻¹ ≠ 0 := by
      intro h; apply h4; field_simp at h; linear_combination h
    field_simp
    ring_nf
  rw [← h7]; exact hs.hasSum

end MathlibExt.EisensteinHalf
