import QOU.Transcendental.MathlibExt.PowerStateExtension.PowKernelShiftLe

/-!
# The shift by 1/b

Archimedean step: T3 shift_inv_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open Complex.Faddeev in
/-- With frequency `−1/b` the shift by `1/b` loses at most the factor `8` above height `b/2`. -/
theorem shift_inv_le {b : ℝ} (hb : 0 < b) {w : ℂ} (hw : b / 2 ≤ w.im) :
    ‖powKernel 1 2 b (-(b : ℂ)⁻¹) w‖ ≤ 8 * ‖powKernel 1 2 b 0 (w + (b : ℂ)⁻¹)‖ := by
  refine le_trans (le_of_eq ?_) (powKernel_shift_le (A := 1) (D := 2) rfl hb hw)
  rw [powKernel, powKernel, norm_mul, mul_zero, zero_mul, exp_zero, mul_one, pow_one, norm_exp]
  congr 2
  rw [show (2 * Real.pi * I * -(b : ℂ)⁻¹ * w) = ((-(2 * Real.pi * b⁻¹) : ℝ) : ℂ) * (I * w) by push_cast; ring, re_ofReal_mul,
    I_mul_re]
  ring

end Complex.StateHeight
