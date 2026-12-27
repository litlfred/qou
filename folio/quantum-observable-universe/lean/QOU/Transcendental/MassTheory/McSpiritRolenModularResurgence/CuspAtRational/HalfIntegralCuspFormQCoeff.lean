import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.CuspAtRational.HalfIntegralCuspFormHasSumExp

/-!
# A half-integral weight cusp form at a cusp `-d/c`: `HalfIntegralCuspForm.qCoeff`

A step of `CuspAtRational`.

Archimedean step: T2 HalfIntegralCuspForm.qCoeff
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

theorem HalfIntegralCuspForm.qCoeff : QCoeff F.a := by
  refine ⟨F.a_zero, fun y hy => ?_⟩
  refine (F.hasSum_exp (z := y * I) (by simpa using hy)).summable.norm.congr fun n => ?_
  rw [norm_mul, norm_qexp]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
