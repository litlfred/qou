import QOU.Transcendental.HyperbolicVolume.Moebius.DistSmulH

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `ofReal_norm_sq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `ofReal_norm_sq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### On the sphere at infinity the action is the Möbius map -/

theorem ofReal_norm_sq (z : ℂ) : ((‖z‖ ^ 2 : ℝ) : ℂ) = z * conj z := by
  rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]

end QOU.HyperbolicVolume
