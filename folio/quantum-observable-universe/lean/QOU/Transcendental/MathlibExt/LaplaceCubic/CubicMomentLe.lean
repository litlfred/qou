/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.GaussPoly.IntervalMomentRecursion
import QOU.Transcendental.MathlibExt.GaussPoly.IntegralMulExpNegMulSq

/-!
# The window cubic moment: `∫_0^T x³ e^{−c x²} dx ≤ 1/(2c²)`

From the exact recursion `integral_pow_add_two_mul_exp_neg_mul_sq` at `m = 1` and
`integral_mul_exp_neg_mul_sq`: the integral equals
`((1 − e^{−cT²})/c − T² e^{−cT²})/(2c)`, which is at most `1/(2c²)`. This is the moment that
bounds the cubic Taylor remainder in Laplace's method (`LaplaceCubic.abs_laplace_cubic_le`).

Archimedean step: T3 integral_cube_mul_exp_neg_mul_sq_le
-/

namespace MathlibExt

open Real

theorem integral_cube_mul_exp_neg_mul_sq_le {c T : ℝ} (hc : 0 < c) :
    ∫ x in (0:ℝ)..T, x ^ 3 * Real.exp (-c * x ^ 2) ≤ 1 / (2 * c ^ 2) := by
  have hrec := integral_pow_add_two_mul_exp_neg_mul_sq hc.ne' 1 0 T
  have h1 := integral_mul_exp_neg_mul_sq hc.ne' 0 T
  simp only [pow_one, zero_pow (two_ne_zero), mul_zero, Real.exp_zero, zero_mul, sub_zero,
    Nat.cast_one] at hrec h1
  rw [show (1 + 2 : ℕ) = 3 from rfl] at hrec
  rw [hrec, h1]
  have he : 0 < Real.exp (-c * T ^ 2) := Real.exp_pos _
  have hT : 0 ≤ T ^ 2 * Real.exp (-c * T ^ 2) := by positivity
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have : (((1:ℝ) + 1) * (-(Real.exp (-c * T ^ 2) - 1) / (2 * c))
      - T ^ (1 + 1) * Real.exp (-c * T ^ 2)) * (2 * c ^ 2)
      = 2 * c * ((1 - Real.exp (-c * T ^ 2)) - c * (T ^ 2 * Real.exp (-c * T ^ 2))) := by
    field_simp; ring
  rw [this]
  nlinarith [mul_nonneg hc.le hT]

end MathlibExt
