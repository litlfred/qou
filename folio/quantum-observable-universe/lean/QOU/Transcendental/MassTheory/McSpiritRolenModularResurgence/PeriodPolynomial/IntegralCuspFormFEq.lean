import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.PeriodPolynomial.IntegralCuspFormQCoeff

/-!
# `IntegralCuspForm.f_eq`

A step of `PeriodPolynomial`.

Archimedean step: T2 IntegralCuspForm.f_eq
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

theorem IntegralCuspForm.f_eq {z : ℂ} (hz : 0 < z.im) : F.f z = qser F.a 0 z := by
  rw [← (F.hasSum_exp hz).tsum_eq, qser]
  simp

end QOU.MassTheory.McSpiritRolenModularResurgence
