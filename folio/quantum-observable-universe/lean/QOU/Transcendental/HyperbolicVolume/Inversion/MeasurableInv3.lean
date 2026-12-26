import QOU.Transcendental.HyperbolicVolume.Inversion.Inv3Inv3

set_option autoImplicit false

/-!
# The inversion of H³: `measurable_inv3`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `measurable_inv3`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

theorem measurable_inv3 : Measurable inv3 := by
  unfold inv3; fun_prop

end QOU.HyperbolicVolume
