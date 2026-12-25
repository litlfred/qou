import QOU.Transcendental.HyperbolicVolume.Moebius.SmulVMul

set_option autoImplicit false

/-!
# The Möbius action of SL₂(ℂ) on H³: `smulV_one`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Moebius`.

Archimedean step: T3 `smulV_one`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem smulV_one (x : H3 ⊕ Option ℂ) : smulV 1 x = x := by
  cases x <;> simp [smulV, smulH_one, smulB_one]

end QOU.HyperbolicVolume
