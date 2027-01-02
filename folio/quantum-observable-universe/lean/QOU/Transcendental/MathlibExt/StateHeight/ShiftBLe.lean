import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAdd

/-!
# The shift by b near Re z = -1

Archimedean step: T3 shift_b_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open Complex.Faddeev in
/-- For `z = 2bw − 1 − b²` with `Im z = c > 0` the shift by `b` makes the integrand with frequency `−1/b` smaller by at most the
factor `(1 − e^{−πc})³`. -/
theorem shift_b_le {b c t : ℝ} (hb : 0 < b) (h3 : 0 < c) {w : ℂ} (hw : 2 * b * w = 1 + b ^ 2 + (t + c * I)) :
    (1 - Real.exp (-(Real.pi * c))) ^ 3 * ‖powKernel 1 2 b (-(b : ℂ)⁻¹) w‖ ≤ ‖powKernel 1 2 b (-(b : ℂ)⁻¹) (w + b)‖ := by
  have pi := Real.pi_pos
  have hbc : 0 < (b : ℂ).re := by simpa using hb
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  obtain ⟨μ, hμ⟩ : ∃ μ, μ = 1 - Real.exp (-(Real.pi * c)) := ⟨_, rfl⟩
  have μ0 : 0 < μ := by rw [hμ, sub_pos, Real.exp_lt_one_iff]; simp only [neg_lt_zero]; positivity
  rw [← hμ]
  obtain ⟨X, hX⟩ : ∃ X, X = exp (2 * Real.pi * I * (b : ℂ) * w) := ⟨_, rfl⟩
  have nX : ‖X‖ = Real.exp (-(Real.pi * c)) := by
    rw [hX, norm_exp, show (2 * Real.pi * I * (b : ℂ) * w) = Real.pi * I * (2 * b * w) by ring, hw,
      show (Real.pi * I * (1 + b ^ 2 + (t + c * I)) : ℂ) = ((-(Real.pi * c) : ℝ) : ℂ) +
        ((Real.pi * (1 + b ^ 2 + t) : ℝ) : ℂ) * I by push_cast; linear_combination (Real.pi * c : ℂ) * I_sq,
      add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
  have X0 : 0 < ‖X‖ := by rw [nX]; exact Real.exp_pos _
  have X1 : ‖X‖ < 1 := by rw [nX, Real.exp_lt_one_iff]; simp only [neg_lt_zero]; positivity
  have l : μ ≤ ‖1 - X‖ := by have := norm_sub_norm_le (1 : ℂ) X; rwa [norm_one, nX, ← hμ] at this
  have s := powKernel_add (A := 1) (D := 2) (ζ := -(b : ℂ)⁻¹) rfl (b := b) (β := b) (w := w) hbc (Or.inl rfl)
    (by rw [← hX]; rintro rfl; rw [norm_one] at X1; exact lt_irrefl _ X1)
  have e1 : exp (2 * Real.pi * I * -(b : ℂ)⁻¹ * b) = 1 := by
    rw [show (2 * Real.pi * I * -(b : ℂ)⁻¹ * b) = ((-1 : ℤ) : ℂ) * (2 * Real.pi * I) by push_cast; field_simp, exp_int_mul_two_pi_mul_I]
  rw [e1, ← hX] at s
  have s' := congrArg norm s
  simp only [norm_mul, norm_pow, norm_neg, norm_one, one_mul, norm_inv, pow_one] at s'
  have i1 : 1 ≤ ‖X‖⁻¹ := (one_le_inv₀ X0).2 X1.le
  have p : μ ^ 3 ≤ ‖X‖⁻¹ * ‖1 - X‖ ^ 3 := by
    calc μ ^ 3 = 1 * μ ^ 3 := (one_mul _).symm
      _ ≤ _ := by gcongr
  rw [s']
  exact mul_le_mul_of_nonneg_right p (norm_nonneg _)

end Complex.StateHeight
