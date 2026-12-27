import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormHasSumTw

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `HalfIntegralCuspForm.eichler_eq`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.eichler_eq
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.eichler_eq (x : ℝ) (w : ℂ) :
    F.eichler (x + w) = qser (F.tw x) ((m : ℝ) - 3 / 2 + 1) w := by
  rw [HalfIntegralCuspForm.eichler, qser]
  refine tsum_congr fun n => ?_
  rw [HalfIntegralCuspForm.tw, qpow, show 2 * π * I * n * (x + w) =
    2 * π * I * n * x + 2 * π * I * n * w by ring, exp_add,
    show (1 - ((m : ℂ) + 1 / 2)) = -(((m : ℝ) - 3 / 2 + 1 : ℝ) : ℂ) by push_cast; ring]
  ring

end QOU.MassTheory.McSpiritRolenModularResurgence
