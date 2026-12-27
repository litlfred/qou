import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.HalfIntegralCuspFormQCoeffTw

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `HalfIntegralCuspForm.hasSum_tw`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.hasSum_tw
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.hasSum_tw (x : ℝ) (t : ℂ) (ht : 0 < t.im) :
    HasSum (fun n : ℕ => F.tw x n * exp (2 * π * I * n * t)) (F.at x t) := by
  refine (F.hasSum_exp (z := x + t) (by rwa [add_im, ofReal_im, zero_add])).congr_fun fun n => ?_
  rw [HalfIntegralCuspForm.tw, mul_assoc, ← exp_add]; congr 2; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
