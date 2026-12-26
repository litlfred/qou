import QOU.Transcendental.HyperbolicVolume.Isometry.SmulHDmPrime

/-!
# The isometries of H³: `smulH_Tm'`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `smulH_Tm'`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem smulH_Tm' (b : ℂ) (p : H3) : smulH (Tm b) p = ⟨p.z + b, p.t, p.pos⟩ := smulH_Tm b p

end QOU.HyperbolicVolume
