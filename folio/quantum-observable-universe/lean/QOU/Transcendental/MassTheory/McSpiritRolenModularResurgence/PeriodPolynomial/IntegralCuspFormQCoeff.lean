import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.PeriodPolynomial.IntegralCuspFormHasSumExp

/-!
# `IntegralCuspForm.qCoeff`

A step of `PeriodPolynomial`.

Archimedean step: T2 IntegralCuspForm.qCoeff
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- The coefficients of a cusp form give a convergent `q`-series. -/
theorem IntegralCuspForm.qCoeff : QCoeff F.a := by
  refine ⟨F.a_zero, fun y hy => ?_⟩
  have h := (F.hasSum_exp (z := I * y) (by simpa using hy)).summable.norm
  refine h.congr fun n => ?_
  rw [norm_mul, norm_exp]
  congr 2
  simp [mul_re, mul_im]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
