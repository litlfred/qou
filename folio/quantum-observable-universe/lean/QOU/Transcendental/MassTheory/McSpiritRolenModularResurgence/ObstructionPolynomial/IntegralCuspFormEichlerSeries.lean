import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ObstructionPolynomial.TypeOne

/-!
# `IntegralCuspForm.eichler_series`

A step of `ObstructionPolynomial`.

Archimedean step: T2 IntegralCuspForm.eichler_series
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- The coefficients of the Eichler integral. -/
theorem IntegralCuspForm.eichler_series : ∃ b : ℕ → ℂ, QCoeff b ∧
    ∀ z : ℂ, 0 < z.im → HasSum (fun n : ℕ => b n * exp (2 * π * I * n * z)) (F.eichler z) := by
  refine ⟨fun n => F.a n * (n : ℂ) ^ (-(((k : ℝ) - 1 : ℝ) : ℂ)), ⟨by simp [F.a_zero], fun y hy =>
    F.qCoeff.summable_pow _ hy⟩, fun z hz => ?_⟩
  exact (F.qCoeff.summable_qser _ hz).hasSum

end QOU.MassTheory.McSpiritRolenModularResurgence
