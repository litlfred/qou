import QOU.Transcendental.FluidDynamics.Sphere3.Metric.CosDist

/-!
# The unit 3-sphere with its geodesic distance: `norm_sub_sq`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `norm_sub_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

lemma norm_sub_sq (p q : S3) : ‖p.v - q.v‖ ^ 2 = 2 - 2 * cos (dist p q) := by
  rw [cos_dist, @norm_sub_sq_real, p.norm_v, q.norm_v]; ring

end S3

end QOU.FluidDynamics
