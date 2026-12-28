import QOU.Transcendental.MathlibExt.StateHeight.NormStateKernelLe
import QOU.Transcendental.MathlibExt.PowerStateIntegral.Defs

/-!
# The size of the integrand of a power of Faddeev's function

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 norm_powKernel_le
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

open QOU.QCalculus.FigureEightResurgence Complex.Faddeev in
/-- **For real `b` the size of the integrand is `e^{Re action(z)/b²}`** up to a bounded factor, where
`z = 2bw − 1 − b²` and `|Re z| < 1`. -/
theorem norm_powKernel_le (A D : ℕ) (m : ℝ) {b : ℝ} (hb : 0 < b) {z w : ℂ} (hz : |z.re| < 1)
    (hw : 2 * b * w = 1 + b ^ 2 + z) :
    ‖powKernel A D b (m / b) w‖ ≤
      Real.exp ((action A D m z).re / b ^ 2 + (A + D) / 2 * (b ^ 2 * ‖tan (Real.pi * (|z.re| : ℝ) / 2)‖)) := by
  have b0 : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have N : ‖nrm b‖ = 1 := by
    rw [nrm, show -(Real.pi * I * (((b : ℂ) ^ 2 + (b : ℂ)⁻¹ ^ 2 + 3) / 6)) =
      ((-(Real.pi * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)) : ℝ) : ℂ) * I by push_cast; ring, norm_exp_ofReal_mul_I]
  have S := norm_stateKernel_le hb hz hw
  rw [norm_mul, N, one_mul] at S
  have w' : w = (1 + b ^ 2 + z) / (2 * b) := by rw [← hw]; field_simp
  -- compare squares
  have sq : ‖powKernel A D b (m / b) w‖ ^ 2 = ‖stateKernel b 0 w‖ ^ (A + D) *
      Real.exp (2 * ((-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z).re / b ^ 2)) := by
    have e : powKernel A D b (m / b) w ^ 2 = stateKernel b 0 w ^ (A + D) *
        exp (2 * ((-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z) / ((b ^ 2 : ℝ) : ℂ))) *
          exp (((Real.pi * ((A - D) / 4 * (1 + b ^ 2) ^ 2 / b ^ 2 + 2 * m * (1 + b ^ 2) / b ^ 2) : ℝ) : ℂ) * I) := by
      have l : powKernel A D b (m / b) w ^ 2 = extension b w ^ (2 * (A + D)) *
          exp (2 * -(A * (Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w))) + 2 * (2 * Real.pi * I * (m / b) * w)) := by
        rw [powKernel]; simp only [exp_add, two_mul]; ring
      have r : stateKernel b 0 w ^ (A + D) = extension b w ^ (2 * (A + D)) *
          exp ((A + D) * -(Real.pi * I * (w ^ 2 - (b + (b : ℂ)⁻¹) * w))) := by
        rw [stateKernel, mul_zero, zero_mul, exp_zero, mul_one, mul_pow, ← pow_mul, ← exp_nat_mul, Nat.cast_add]
      rw [l, r, mul_assoc (extension b w ^ (2 * (A + D))), mul_assoc (extension b w ^ (2 * (A + D))), ← exp_add, ← exp_add]
      congr 2
      rw [w']; push_cast; field_simp; ring
    have := congrArg norm e
    rw [norm_pow, norm_mul, norm_mul, norm_pow, norm_exp_ofReal_mul_I, mul_one, norm_exp] at this
    rw [this, show (2 * ((-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z) / ((b ^ 2 : ℝ) : ℂ)) : ℂ) =
      ((2 : ℝ) : ℂ) * ((-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z) / ((b ^ 2 : ℝ) : ℂ)) by push_cast; ring,
      re_ofReal_mul, div_ofReal_re]
  refine (pow_le_pow_iff_left₀ (norm_nonneg _) (Real.exp_pos _).le two_ne_zero).1 ?_
  rw [sq, ← Real.exp_nat_mul]
  calc _ ≤ Real.exp ((height z).re / b ^ 2 + b ^ 2 * ‖tan (Real.pi * (|z.re| : ℝ) / 2)‖) ^ (A + D) * _ := by gcongr
    _ = _ := by
        rw [← Real.exp_nat_mul, ← Real.exp_add]
        congr 1
        rw [action, show ((A + D : ℂ) / 2 * height z - Real.pi * I * (A - D) / 8 * z ^ 2 + Real.pi * I * m * z) =
          (((A + D) / 2 : ℝ) : ℂ) * height z + (-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z) by push_cast; ring,
          add_re _ (-(Real.pi * I * (A - D) / 8 * z ^ 2) + Real.pi * I * m * z), re_ofReal_mul]
        push_cast; ring

end Complex.StateHeight
