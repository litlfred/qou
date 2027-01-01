import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.QuantumModular

/-!
# `HalfIntegralCuspForm.differentiableAt_eichler`

A step of `EichlerQMF`.

Archimedean step: T2 HalfIntegralCuspForm.differentiableAt_eichler
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.differentiableAt_eichler {z : ℂ} (hz : 0 < z.im) :
    DifferentiableAt ℂ F.eichler z := by
  have h := (hasDerivAt_qser (F.qCoeff_tw 0) ((m : ℝ) - 3 / 2 + 1) hz).differentiableAt
  refine h.congr_of_eventuallyEq (.of_forall fun w => ?_)
  rw [← F.eichler_eq 0 w]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
