import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric.DistDef

/-!
# Hyperbolic 3-space, upper half-space model: `dist_nonneg'`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Metric`.

Archimedean step: T3 `dist_nonneg'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open UpperHalfPlane Topology Set

namespace QOU.FluidDynamics

namespace H3

lemma dist_nonneg' (p q : H3) : 0 ≤ dist p q := by rw [dist_def]; exact dist_nonneg

end H3

end QOU.FluidDynamics
