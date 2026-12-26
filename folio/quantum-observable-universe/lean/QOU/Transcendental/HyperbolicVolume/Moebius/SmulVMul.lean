import QOU.Transcendental.HyperbolicVolume.Moebius.LiftSmulV

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulV_mul`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulV_mul`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulV_mul (g h : SL2) (x : H3 ⊕ Option ℂ) : smulV (g * h) x = smulV g (smulV h x) := by
  cases x <;> simp [smulV, smulH_mul, smulB_mul]

end QOU.HyperbolicVolume
