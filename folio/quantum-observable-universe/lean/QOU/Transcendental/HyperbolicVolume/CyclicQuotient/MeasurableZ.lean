import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.VolSlab

/-!
# Quotients of H³ by one Möbius map: `measurable_z`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `measurable_z`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem measurable_z : Measurable H3.z := measurable_fst.comp H3.measurableEmbedding_coords.measurable

end QOU.HyperbolicVolume
