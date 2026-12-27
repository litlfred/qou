import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ObstructionPolynomial.ObstructionOfPolynomial

/-!
# `IntegralCuspForm.eq_slash`

A step of `ObstructionPolynomial`.

Archimedean step: T2 IntegralCuspForm.eq_slash
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

variable {N k : ℕ} (F : IntegralCuspForm N k)

/-- A cusp form is its own weight-`k` slash. -/
theorem IntegralCuspForm.eq_slash {γ : SL2Z} (hγ : γ ∈ Gamma0 N) {z : ℂ} (hz : z ∈ upperHalf) :
    F.f z = ((γ.c : ℂ) * z + γ.d) ^ (-(k : ℤ)) * F.f (moebius γ z) := by
  rw [F.modular γ hγ z hz, zpow_neg, zpow_natCast,
    inv_mul_cancel_left₀ (pow_ne_zero _ (hasDerivAt_moebius hz).1)]

end QOU.MassTheory.McSpiritRolenModularResurgence
