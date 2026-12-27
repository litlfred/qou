import QOU.Transcendental.FluidDynamics.Sphere3.Metric.DistEq

/-!
# The unit 3-sphere with its geodesic distance: `cos_dist`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `cos_dist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

theorem cos_dist (p q : S3) : cos (dist p q) = ⟪p.v, q.v⟫ := by
  rw [dist_eq, cos_angle, p.norm_v, q.norm_v]; simp

end S3

end QOU.FluidDynamics
