import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.Coords

/-!
# Hyperbolic 3-space, upper half-space model: `coords_injective`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `coords_injective`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma coords_injective : Function.Injective coords := fun _ _ h =>
  H3.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

end H3

end QOU.FluidDynamics
