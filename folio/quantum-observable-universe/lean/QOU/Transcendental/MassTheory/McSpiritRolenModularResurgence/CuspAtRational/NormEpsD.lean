import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormDOdd

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `norm_epsD`

A step of `CuspAtRational`.

Archimedean step: T2 norm_epsD
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem norm_epsD (d : ℤ) : ‖epsD d‖ = 1 := by unfold epsD; split_ifs <;> simp

end QOU.MassTheory.McSpiritRolenModularResurgence
