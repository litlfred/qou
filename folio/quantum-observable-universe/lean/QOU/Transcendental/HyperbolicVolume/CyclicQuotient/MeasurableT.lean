import QOU.Transcendental.HyperbolicVolume.CyclicQuotient.MeasurableZ

/-!
# Quotients of H³ by one Möbius map: `measurable_t`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CyclicQuotient`.

Archimedean step: T3 `measurable_t`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem measurable_t : Measurable H3.t := measurable_snd.comp H3.measurableEmbedding_coords.measurable

end QOU.HyperbolicVolume
