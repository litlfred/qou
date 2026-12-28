import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.PeriodPolynomial.IntegralCuspFormFEq

/-!
# `IntegralCuspForm.hasDerivAt_prim`

A step of `PeriodPolynomial`.

Archimedean step: T2 IntegralCuspForm.hasDerivAt_prim
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- The iterated primitives of `f`. -/
noncomputable def IntegralCuspForm.prim (j : ℕ) (z : ℂ) : ℂ :=
  ((2 * π * I) ^ j)⁻¹ * qser F.a j z

theorem IntegralCuspForm.hasDerivAt_prim (j : ℕ) {z : ℂ} (hz : 0 < z.im) :
    HasDerivAt (F.prim (j + 1)) (F.prim j z) z := by
  refine ((hasDerivAt_qser F.qCoeff ((j + 1 : ℕ) : ℝ) hz).const_mul
    ((2 * π * I) ^ (j + 1))⁻¹).congr_deriv ?_
  have h : (2 * π * I : ℂ) ≠ 0 := two_pi_I_ne_zero
  rw [prim, show (((j + 1 : ℕ) : ℝ) - 1) = j by push_cast; ring, pow_succ]
  field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
