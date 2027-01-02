import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAdd

/-!
# The shift by 1/b

One step towards the state integral with `φ_b^{A+D}` as an analytic function of `(ζ, b)`.

Archimedean step: T3 powKernel_shift_le
-/

set_option autoImplicit false

namespace Complex.Faddeev

open MeasureTheory Filter Topology Set

/-- Above the real axis the shift by `1/b` changes the integrand by the factor `X^{−A}` up to a constant, where
`|X| = e^{−2π Im w/b}`. -/
theorem powKernel_shift_le {A D : ℕ} (hAD : A + D = 3) {b : ℝ} (hb : 0 < b) {w : ℂ} (hw : b / 2 ≤ w.im) :
    ‖powKernel A D b 0 w‖ * Real.exp (2 * Real.pi * b⁻¹ * w.im) ^ A ≤ 8 * ‖powKernel A D b 0 (w + (b : ℂ)⁻¹)‖ := by
  have pi := Real.pi_pos
  obtain ⟨X, hX⟩ : ∃ X, X = exp (2 * Real.pi * I * (b : ℂ)⁻¹ * w) := ⟨_, rfl⟩
  have nX : ‖X‖ = (Real.exp (2 * Real.pi * b⁻¹ * w.im))⁻¹ := by
    rw [hX, norm_exp, show (2 * Real.pi * I * (b : ℂ)⁻¹ * w) = ((2 * Real.pi * b⁻¹ : ℝ) : ℂ) * (I * w) by push_cast; ring,
      re_ofReal_mul, I_mul_re, mul_neg, Real.exp_neg]
  have h1 : 2 ≤ Real.exp (2 * Real.pi * b⁻¹ * w.im) := by
    have h1 : b⁻¹ * (b / 2) ≤ b⁻¹ * w.im := by gcongr
    rw [show b⁻¹ * (b / 2) = 1 / 2 by field_simp] at h1
    have h2 : 1 ≤ 2 * Real.pi * b⁻¹ * w.im := by nlinarith [Real.two_le_pi]
    linarith [Real.add_one_le_exp (1 : ℝ), Real.exp_le_exp.2 h2]
  have hh : ‖X‖ ≤ 1 / 2 := by rw [nX, one_div]; exact inv_anti₀ two_pos h1
  have X1 : X ≠ 1 := fun h => by rw [h, norm_one] at hh; norm_num at hh
  have l : 1 / 2 ≤ ‖1 - X‖ := by have := norm_sub_norm_le (1 : ℂ) X; rw [norm_one] at this; linarith
  have := powKernel_add (ζ := 0) hAD (b := b) (β := (b : ℂ)⁻¹) (w := w) (by simpa using hb) (Or.inr rfl) (hX ▸ X1)
  rw [this, ← hX, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_pow, norm_inv, norm_neg, norm_one, nX, inv_inv,
    mul_zero, zero_mul, exp_zero, norm_one, one_pow, one_mul, one_mul]
  have c : 1 / 8 ≤ ‖1 - X‖ ^ 3 := by
    calc (1 / 8 : ℝ) = (1 / 2) ^ 3 := by norm_num
      _ ≤ _ := by gcongr
  have p : 0 ≤ ‖powKernel A D b 0 w‖ * Real.exp (2 * Real.pi * b⁻¹ * w.im) ^ A := by positivity
  nlinarith [mul_le_mul_of_nonneg_left c p]

end Complex.Faddeev
