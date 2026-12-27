import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ObstructionPolynomial

/-!
# McSpirit–Rolen, Theorem 1.5: `HalfIntegralCuspForm.rayDecay_cusp'`

A step of `Theorem15`.

Archimedean step: T2 HalfIntegralCuspForm.rayDecay_cusp'
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N m : ℕ} (F : HalfIntegralCuspForm N m)

/-- `HalfIntegralCuspForm.rayDecay_cusp` at the real number `-d/c`. -/
theorem HalfIntegralCuspForm.rayDecay_cusp' {γ : SL2Z} (hγ : γ ∈ Gamma0 N) (hc : γ.c ≠ 0) :
    RayDecay (F.at ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ)) := by
  rw [show ((-(γ.d / γ.c : ℝ) : ℝ) : ℂ) = (-((γ.d : ℂ) / γ.c)) by push_cast; rfl]
  exact F.rayDecay_cusp hγ hc

end QOU.MassTheory.McSpiritRolenModularResurgence
