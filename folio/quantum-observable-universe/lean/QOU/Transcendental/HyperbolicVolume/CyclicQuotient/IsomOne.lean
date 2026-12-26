import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomMul

/-!
# Quotients of H³ by one Möbius map: `isom_one`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `isom_one`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem isom_one : isom 1 = 1 := IsometryEquiv.ext smulH_one

end QOU.HyperbolicVolume
