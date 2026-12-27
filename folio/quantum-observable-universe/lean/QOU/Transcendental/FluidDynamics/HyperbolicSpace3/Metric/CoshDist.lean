import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.CoshDistPt
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.DistDef

/-!
# Hyperbolic 3-space, upper half-space model: `cosh_dist`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `cosh_dist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

/-- **The distance** of the metric `(|dz|² + dt²)/t²`. -/
theorem cosh_dist (p q : H3) :
    Real.cosh (dist p q) = 1 + (‖p.z - q.z‖ ^ 2 + (p.t - q.t) ^ 2) / (2 * p.t * q.t) := by
  rw [dist_def, cosh_dist_pt, zero_sub, neg_sq]

end H3

end QOU.FluidDynamics
