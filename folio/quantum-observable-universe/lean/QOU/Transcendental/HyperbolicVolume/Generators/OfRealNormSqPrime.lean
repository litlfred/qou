import QOU.Transcendental.HyperbolicVolume.Invariance

set_option autoImplicit false

/-!
# SL₂(ℂ) preserves hyperbolic volume: `ofReal_norm_sq'`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Generators`.

Archimedean step: T3 `ofReal_norm_sq'`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### The generators of `SL₂(ℂ)` -/

theorem ofReal_norm_sq' (z : ℂ) : ((‖z‖ : ℂ)) ^ 2 = z * conj z := by
  rw [← ofReal_pow, ofReal_norm_sq]

end QOU.HyperbolicVolume
