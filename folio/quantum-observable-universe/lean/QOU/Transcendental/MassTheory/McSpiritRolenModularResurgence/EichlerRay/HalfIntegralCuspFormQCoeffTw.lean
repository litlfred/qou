import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.EichlerRay.MedConstNe

/-!
# The Eichler integral near a cusp, as a mean of ray integrals: `HalfIntegralCuspForm.qCoeff_tw`

A step of `EichlerRay`.

Archimedean step: T2 HalfIntegralCuspForm.qCoeff_tw
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MathlibExt.MedianSum Asymptotics
open scoped Real

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- The coefficients of `f(x + t)`. -/
noncomputable def HalfIntegralCuspForm.tw (x : ℝ) (n : ℕ) : ℂ := F.a n * exp (2 * π * I * n * x)

theorem HalfIntegralCuspForm.qCoeff_tw (x : ℝ) : QCoeff (F.tw x) := by
  refine ⟨by simp [HalfIntegralCuspForm.tw, F.a_zero], fun y hy => ?_⟩
  refine (F.qCoeff.summable y hy).congr fun n => ?_
  rw [HalfIntegralCuspForm.tw, norm_mul, norm_qexp]; simp

end QOU.MassTheory.McSpiritRolenModularResurgence
