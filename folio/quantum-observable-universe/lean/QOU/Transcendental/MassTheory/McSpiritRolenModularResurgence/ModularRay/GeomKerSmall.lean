import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.ModularRay.HasGermIsGevrey1

/-!
# The series of ray integrals is modular resurgent: `geomKer_small`

A step of `ModularRay`.

Archimedean step: T2 geomKer_small
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

/-- The kernel `x^ℓ / (1 - x)`. -/
noncomputable def geomKer (ℓ : ℕ) (x : ℂ) : ℂ := x ^ ℓ * (1 - x)⁻¹

theorem geomKer_small (ℓ : ℕ) {x : ℂ} (hx : ‖x‖ ≤ 1 / 2) : ‖geomKer ℓ x‖ ≤ 2 * ‖x‖ ^ ℓ := by
  have h1 : 1 / 2 ≤ ‖1 - x‖ := by
    have := norm_sub_norm_le (1 : ℂ) x
    rw [norm_one] at this; linarith
  rw [geomKer, norm_mul, norm_pow, norm_inv, mul_comm]
  gcongr
  rw [inv_le_comm₀ (by linarith) two_pos]; linarith

end QOU.MassTheory.McSpiritRolenModularResurgence
