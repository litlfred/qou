import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.DifferentiableAtPsi

/-!
# The Type-6 function is a holomorphic quantum modular form: `type6_add_int`

A step of `Type6QMF`.

Archimedean step: T2 type6_add_int
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

theorem type6_add_int (z : ℂ) (n : ℤ) : type6 (z + n) = type6 z := by
  rw [type6, type6]
  congr 2
  refine tsum_congr fun k => ?_
  rw [qpow, qpow, show 2 * π * I * k * (z + n) = 2 * π * I * k * z + ((k * n : ℤ) : ℂ) * (2 * π * I)
    by push_cast; ring, exp_add, exp_int_mul_two_pi_mul_I, mul_one]

end QOU.MassTheory.McSpiritRolenModularResurgence
