import QOU.Transcendental.MathlibExt.CyclicPoch.InterpShift
import QOU.Transcendental.MassTheory.FiveTwoVolume.PolyShift

/-!
# The integrand under the shift by one

Archimedean step: T3 integrand_shift
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex _root_.MathlibExt.CyclicPoch

/-- `integrand (z + 1) - integrand z = edge z ((1 - w)³ + w)/(w (1 - w))` with `w = e^{2πiz}`, for `-1 < Re z < 0`. The sum `poly` drops out. -/
theorem integrand_shift {N : ℕ} (hN : N ≠ 0) {z : ℂ} (h1 : -1 < z.re) (h2 : z.re < 0) :
    integrand N (z + 1) - integrand N z =
      edge N z * (((1 - cexp (2 * Real.pi * I * z)) ^ 3 * cexp (-(2 * Real.pi * I * z)) + 1) / (1 - cexp (2 * Real.pi * I * z))) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have e1 : cexp (2 * Real.pi * I * (z + 1)) = cexp (2 * Real.pi * I * z) := by rw [mul_add, exp_add, mul_one, exp_two_pi_mul_I, mul_one]
  have e2 : gauss N (z + 1) = gauss N z * -cexp (-(2 * Real.pi * I / N * (z + 1))) := by
    rw [gauss, gauss, show Real.pi * I * (z + 1) - 2 * Real.pi * I / N * ((z + 1) * (z + 1 + 1) / 2) =
      (Real.pi * I * z - 2 * Real.pi * I / N * (z * (z + 1) / 2)) + -(2 * Real.pi * I / N * (z + 1)) + Real.pi * I by ring, exp_add, exp_add,
      exp_pi_mul_I]; ring
  have e3 : edge N (z + 1) * poly N (z + 1) = edge N z * (step N (z + 1) * poly N (z + 1)) := by
    rw [edge, edge, e2, interp_add_one hN h1 h2, step]; ring
  rw [integrand, integrand, e1, e3, poly_shift hN, ← sub_div, ← neg_sub (cexp (2 * Real.pi * I * z)) 1, div_neg, ← mul_neg, div_eq_mul_inv,
    div_eq_mul_inv]
  ring

end QOU.Mass.FiveTwoVolume
