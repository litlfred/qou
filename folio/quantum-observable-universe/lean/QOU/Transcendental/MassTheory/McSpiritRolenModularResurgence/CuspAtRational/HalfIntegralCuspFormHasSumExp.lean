import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormMuEqNu

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.hasSum_exp`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.hasSum_exp
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.hasSum_exp {z : ℂ} (hz : 0 < z.im) :
    HasSum (fun n : ℕ => F.a n * exp (2 * π * I * n * z)) (F.f z) := F.qExpansion z hz

end QOU.MassTheory.McSpiritRolenModularResurgence
