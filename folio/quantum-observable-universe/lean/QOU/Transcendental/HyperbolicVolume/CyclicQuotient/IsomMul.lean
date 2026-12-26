import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.IsomApply

/-!
# Quotients of H³ by one Möbius map: `isom_mul`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `isom_mul`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem isom_mul (g h : SL2) : isom (g * h) = isom g * isom h := IsometryEquiv.ext fun p => smulH_mul g h p

end QOU.HyperbolicVolume
