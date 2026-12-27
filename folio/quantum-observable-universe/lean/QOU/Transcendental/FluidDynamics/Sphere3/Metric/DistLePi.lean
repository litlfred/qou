import QOU.Transcendental.FluidDynamics.Sphere3.Metric.InstDist

/-!
# The unit 3-sphere with its geodesic distance: `dist_le_pi`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `dist_le_pi`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- There are no larger distances than `π`. -/
theorem dist_le_pi (p q : S3) : dist p q ≤ π := angle_le_pi _ _

end S3

end QOU.FluidDynamics
