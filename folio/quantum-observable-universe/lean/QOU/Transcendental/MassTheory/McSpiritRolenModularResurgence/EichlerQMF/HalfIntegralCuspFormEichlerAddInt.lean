import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerQMF.HalfIntegralCuspFormDifferentiableAtEichler

/-!
# The Eichler integral is a holomorphic quantum modular form: `HalfIntegralCuspForm.eichler_add_int`

A step of `EichlerQMF`.

Archimedean step: T2 HalfIntegralCuspForm.eichler_add_int
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.eichler_add_int (b : ℤ) (z : ℂ) : F.eichler (z + b) = F.eichler z := by
  rw [HalfIntegralCuspForm.eichler, HalfIntegralCuspForm.eichler]
  refine tsum_congr fun n => ?_
  congr 1
  rw [qpow, qpow, show 2 * π * I * n * (z + b) = 2 * π * I * n * z +
    ((n * b : ℤ) : ℂ) * (2 * π * I) by push_cast; ring, exp_add, exp_int_mul_two_pi_mul_I, mul_one]

end QOU.MassTheory.McSpiritRolenModularResurgence
