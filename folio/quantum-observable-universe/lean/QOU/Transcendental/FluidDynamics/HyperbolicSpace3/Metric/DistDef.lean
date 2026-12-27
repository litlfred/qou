import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.InstDist

/-!
# Hyperbolic 3-space, upper half-space model: `dist_def`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `dist_def`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma dist_def (p q : H3) : dist p q = dist (pt 0 p.t p.pos) (pt ‖p.z - q.z‖ q.t q.pos) := rfl

end H3

end QOU.FluidDynamics
