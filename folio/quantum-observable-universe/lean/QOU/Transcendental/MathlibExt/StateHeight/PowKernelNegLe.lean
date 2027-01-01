import QOU.Transcendental.MathlibExt.StateHeight.ReHeightLe
import QOU.Transcendental.MathlibExt.StateHeight.NormPowKernelLe
import QOU.Transcendental.MathlibExt.PowerStateIntegral.PowKernelAdd

/-!
# The integrand at ζ = −1/b on a line close to the first pole

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 powKernel_neg_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open Complex.Faddeev in
/-- **The integrand of `5₂` at `ζ = −1/b` on the line `Re w = b/4`**, for real `0 < b ≤ 1/2`. The action
`(3/2) height(z) − πiz²/8 − πiz` is purely imaginary for `Re z = −1`, `Im z > 0`, so there is no exponential growth. -/
theorem powKernel_neg_le {b : ℝ} (hb : 0 < b) (hb1 : b ≤ 1 / 2) (y : ℝ) :
    ‖powKernel 2 1 b (-(b : ℂ)⁻¹) (((b / 4 : ℝ) : ℂ) + y * I)‖ ≤
      Real.exp 1 * (b⁻¹ ^ 6 * Real.exp (-(Real.pi * b * |y|))) := by
  have pi := Real.pi_pos
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have b2 : b ^ 2 ≤ 1 / 4 := by nlinarith
  have b20 : 0 < b ^ 2 := by positivity
  obtain ⟨w, hw⟩ : ∃ w : ℂ, w = ((b / 4 : ℝ) : ℂ) + y * I := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = Real.exp (-(2 * Real.pi * b * y)) := ⟨_, rfl⟩
  have r0 : 0 < r := hr ▸ Real.exp_pos _
  -- the factor of the shift by b
  have eX : exp (2 * Real.pi * I * b * w) = (r : ℂ) * exp (((Real.pi * b ^ 2 / 2 : ℝ) : ℂ) * I) := by
    rw [hr, ofReal_exp, ← exp_add, hw]; congr 1; push_cast; linear_combination 2 * Real.pi * b * y * I_sq
  obtain ⟨X, hX⟩ : ∃ X, X = exp (2 * Real.pi * I * b * w) := ⟨_, rfl⟩
  rw [← hX] at eX
  have nX : ‖X‖ = r := by rw [eX, norm_mul, norm_exp_ofReal_mul_I, mul_one, norm_real, Real.norm_of_nonneg r0.le]
  have s : b ^ 2 ≤ Real.sin (Real.pi * b ^ 2 / 2) := by
    have := Real.mul_le_sin (x := Real.pi * b ^ 2 / 2) (by positivity) (by nlinarith)
    refine le_trans (le_of_eq ?_) this; field_simp
  have c1 : r * b ^ 2 ≤ ‖1 - X‖ := by
    refine le_trans ?_ (abs_im_le_norm _)
    rw [sub_im, one_im, zero_sub, abs_neg, eX, im_ofReal_mul, exp_ofReal_mul_I_im]
    exact (mul_le_mul_of_nonneg_left s r0.le).trans (le_abs_self _)
  have c2 : b ^ 2 ≤ ‖1 - X‖ := by
    have e : ‖1 - X‖ = ‖exp (((-(Real.pi * b ^ 2 / 2) : ℝ) : ℂ) * I) - r‖ := by
      rw [← one_mul ‖exp _ - _‖, ← norm_exp_ofReal_mul_I (Real.pi * b ^ 2 / 2), ← norm_mul, mul_sub, ← exp_add, eX,
        show ((Real.pi * b ^ 2 / 2 : ℝ) : ℂ) * I + ((-(Real.pi * b ^ 2 / 2) : ℝ) : ℂ) * I = 0 by push_cast; ring, exp_zero,
        mul_comm (r : ℂ)]
    rw [e]
    refine le_trans ?_ (abs_im_le_norm _)
    rw [sub_im, ofReal_im, sub_zero, exp_ofReal_mul_I_im, Real.sin_neg, abs_neg]
    exact s.trans (le_abs_self _)
  have p1 : 0 < ‖1 - X‖ := b20.trans_le c2
  have X1 : X ≠ 1 := fun h => by rw [h, sub_self, norm_zero] at p1; exact lt_irrefl _ p1
  have step : ‖powKernel 2 1 b (-(b : ℂ)⁻¹) w‖ * ‖1 - X‖ ^ 3 = r ^ 2 * ‖powKernel 2 1 b (-(b : ℂ)⁻¹) (w + b)‖ := by
    have := powKernel_add (A := 2) (D := 1) (ζ := -(b : ℂ)⁻¹) rfl (by simpa using hb) (Or.inl rfl) (hX ▸ X1)
    rw [this, ← hX, norm_mul, norm_mul, norm_mul, norm_mul, norm_pow, norm_pow, norm_pow, norm_inv, norm_neg, norm_one, nX,
      show 2 * Real.pi * I * -(b : ℂ)⁻¹ * b = ((-(2 * Real.pi) : ℝ) : ℂ) * I by push_cast; field_simp, norm_exp_ofReal_mul_I]
    field_simp
  -- the shifted kernel
  obtain ⟨z, hz⟩ : ∃ z : ℂ, z = ((-1 + 3 * b ^ 2 / 2 : ℝ) : ℂ) + ((2 * b * y : ℝ) : ℂ) * I := ⟨_, rfl⟩
  have zr : z.re = -1 + 3 * b ^ 2 / 2 := by rw [hz, add_re, ofReal_re, re_ofReal_mul, I_re, mul_zero, add_zero]
  have zi : z.im = 2 * b * y := by rw [hz, add_im, ofReal_im, im_ofReal_mul, I_im, mul_one, zero_add]
  have z1 : -1 < z.re := by rw [zr]; linarith
  have z2 : z.re < 0 := by rw [zr]; linarith
  have k := norm_powKernel_le 2 1 (-1) hb (z := z) (w := w + b) (abs_lt.2 ⟨z1, by linarith⟩) (by
    rw [hz, hw]; push_cast; ring)
  rw [show (((-1 : ℝ) : ℂ) / b : ℂ) = -(b : ℂ)⁻¹ by push_cast; ring] at k
  have T : b ^ 2 * ‖tan (Real.pi * (|z.re| : ℝ) / 2)‖ ≤ 2 / 3 := by
    obtain ⟨ε, hε⟩ : ∃ ε, ε = 3 * b ^ 2 / 2 := ⟨_, rfl⟩
    have ε0 : 0 < ε := by rw [hε]; positivity
    have ε1 : ε ≤ 1 := by rw [hε]; linarith
    have a : |z.re| = 1 - ε := by rw [abs_of_neg z2, zr, hε]; ring
    have sε : ε ≤ Real.sin (Real.pi * ε / 2) := by
      have := Real.mul_le_sin (x := Real.pi * ε / 2) (by positivity) (by nlinarith)
      refine le_trans (le_of_eq ?_) this; field_simp
    rw [a, show (Real.pi * ((1 - ε : ℝ) : ℂ) / 2 : ℂ) = ((Real.pi / 2 - Real.pi * ε / 2 : ℝ) : ℂ) by push_cast; ring,
      ← ofReal_tan, norm_real, Real.tan_pi_div_two_sub, Real.norm_eq_abs, abs_inv, Real.tan_eq_sin_div_cos, abs_div, inv_div]
    have cc := Real.abs_cos_le_one (Real.pi * ε / 2)
    calc b ^ 2 * (|Real.cos (Real.pi * ε / 2)| / |Real.sin (Real.pi * ε / 2)|) ≤ b ^ 2 * (1 / ε) := by
          gcongr
          exact sε.trans (le_abs_self _)
      _ = 2 / 3 := by rw [hε]; field_simp
  have act : (0 ≤ y → (action 2 1 (-1) z).re / b ^ 2 ≤ 3 * (Real.pi * b * y)) ∧
      (y ≤ 0 → (action 2 1 (-1) z).re / b ^ 2 ≤ 0) := by
    have h := re_height_le z1 z2
    have e : (action 2 1 (-1) z).re = 3 / 2 * (height z).re + Real.pi / 4 * (z.re * z.im) + Real.pi * z.im := by
      rw [action, show (((2 : ℕ) + (1 : ℕ) : ℂ) / 2 * height z - Real.pi * I * ((2 : ℕ) - (1 : ℕ)) / 8 * z ^ 2 +
        Real.pi * I * ((-1 : ℝ) : ℂ) * z : ℂ) = ((3 / 2 : ℝ) : ℂ) * height z + ((-(Real.pi / 8) : ℝ) : ℂ) * (I * z ^ 2) +
          ((-Real.pi : ℝ) : ℂ) * (I * z) by push_cast; ring, add_re, add_re, re_ofReal_mul, re_ofReal_mul, re_ofReal_mul,
          I_mul_re, I_mul_re, sq, mul_im]
      ring
    refine ⟨fun hy => ?_, fun hy => ?_⟩
    · have i0 : 0 ≤ z.im := by rw [zi]; positivity
      rw [abs_of_nonneg i0] at h
      rw [div_le_iff₀ b20, e]
      have : 3 / 2 * (Real.pi * z.re * z.im / 2) + Real.pi / 4 * (z.re * z.im) + Real.pi * z.im =
        3 * (Real.pi * b * y) * b ^ 2 := by rw [zr, zi]; ring
      linarith
    · have i0 : z.im ≤ 0 := by rw [zi]; exact mul_nonpos_of_nonneg_of_nonpos (by positivity) hy
      rw [abs_of_nonpos i0] at h
      refine div_nonpos_of_nonpos_of_nonneg ?_ b20.le
      rw [e]
      have : 3 / 2 * (Real.pi * z.re * -z.im / 2) + Real.pi / 4 * (z.re * z.im) + Real.pi * z.im =
        Real.pi * z.im * (1 - z.re / 2) := by ring
      have := mul_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos pi.le i0) (by linarith : 0 ≤ 1 - z.re / 2)
      linarith
  have T' : ((2 : ℕ) + (1 : ℕ) : ℝ) / 2 * (b ^ 2 * ‖tan (Real.pi * (|z.re| : ℝ) / 2)‖) ≤ 1 := by push_cast; linarith
  rw [← hw]
  have N0 := norm_nonneg (powKernel 2 1 b (-(b : ℂ)⁻¹) w)
  obtain ⟨N, hN⟩ : ∃ N, N = ‖powKernel 2 1 b (-(b : ℂ)⁻¹) w‖ := ⟨_, rfl⟩
  rw [← hN] at step N0 ⊢
  suffices h : N * b ^ 6 ≤ Real.exp 1 * Real.exp (-(Real.pi * b * |y|)) by
    calc N = N * b ^ 6 * b⁻¹ ^ 6 := by field_simp
      _ ≤ Real.exp 1 * Real.exp (-(Real.pi * b * |y|)) * b⁻¹ ^ 6 := by gcongr
      _ = _ := by ring
  rcases le_total 0 y with hy | hy
  · calc N * b ^ 6 = N * (b ^ 2) ^ 3 := by ring
      _ ≤ N * ‖1 - X‖ ^ 3 := by gcongr
      _ = _ := step
      _ ≤ r ^ 2 * Real.exp (3 * (Real.pi * b * y) + 1) := by
          gcongr
          exact k.trans (Real.exp_le_exp.2 (add_le_add (act.1 hy) T'))
      _ = _ := by rw [hr, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add, abs_of_nonneg hy]; congr 1; push_cast; ring
  · have h1 : N * b ^ 6 * r ≤ Real.exp 1 := by
      have : N * b ^ 6 * r * r ^ 2 ≤ Real.exp 1 * r ^ 2 := calc
        _ = N * (r * b ^ 2) ^ 3 := by ring
        _ ≤ N * ‖1 - X‖ ^ 3 := by gcongr
        _ = _ := step
        _ ≤ r ^ 2 * Real.exp (0 + 1) := by
          gcongr
          exact k.trans (Real.exp_le_exp.2 (add_le_add (act.2 hy) T'))
        _ = _ := by rw [zero_add, mul_comm]
      exact le_of_mul_le_mul_right this (by positivity)
    calc N * b ^ 6 = N * b ^ 6 * r * Real.exp (2 * Real.pi * b * y) := by
          rw [mul_assoc _ r, hr, ← Real.exp_add]; simp
      _ ≤ Real.exp 1 * Real.exp (2 * Real.pi * b * y) := by gcongr
      _ ≤ _ := by
          gcongr
          rw [abs_of_nonpos hy]
          have : Real.pi * b * y ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) hy
          linarith

end Complex.StateHeight
