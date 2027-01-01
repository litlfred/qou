import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6QMF.ReT

/-!
# The Type-6 function is a holomorphic quantum modular form: `type6_eq_lam`

A step of `Type6QMF`.

Archimedean step: T2 type6_eq_lam
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.EisensteinHalf
open scoped Real ComplexConjugate

theorem type6_eq_lam (z : ℂ) : type6 z = 1 - 4 * lam (-2 * π * I * z) := by
  rw [type6, lam_eq]
  congr 2
  refine tsum_congr fun n => ?_
  rw [qpow]; congr 2; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
