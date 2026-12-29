import QOU.Transcendental.FluidDynamics.Sphere3.Metric.InstDist

/-!
# The unit 3-sphere with its geodesic distance: `dist_eq`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `dist_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- **The distance** is the angle. -/
theorem dist_eq (p q : S3) : dist p q = angle p.v q.v := rfl

end S3

end QOU.FluidDynamics
