import QOU.Transcendental.HyperbolicVolume.CentralIsometry.LinkVolume

/-!
# Groups with a common commuting isometry: `linkVolume_torusLink`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `linkVolume_torusLink`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **The volume of every torus link is `0`.** -/
theorem linkVolume_torusLink {p q : ℕ} (hp : p ≠ 0) (hq : q ≠ 0) : linkVolume (torusLink p q) = 0 :=
  linkVolume_eq_zero (torusLink_not_hyperbolic hp hq)

end QOU.HyperbolicVolume
