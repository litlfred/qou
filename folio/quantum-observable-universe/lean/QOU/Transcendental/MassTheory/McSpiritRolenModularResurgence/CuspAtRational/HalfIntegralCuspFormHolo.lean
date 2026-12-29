import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormQCoeff

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.holo`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.holo
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.holo {z : ℂ} (hz : 0 < z.im) : DifferentiableAt ℂ F.f z := by
  have h := (hasDerivAt_qser F.qCoeff 0 hz).differentiableAt
  refine h.congr_of_eventuallyEq ?_
  filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds hz] with w hw
  rw [← (F.hasSum_exp hw).tsum_eq, qser]
  simp

end QOU.MassTheory.McSpiritRolenModularResurgence
