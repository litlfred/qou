import QOU.Transcendental.FluidDynamics.Sphere3.Metric.InstMetricSpace

/-!
# The unit 3-sphere with its geodesic distance: `norm_sub_le_dist`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `norm_sub_le_dist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

lemma norm_sub_le_dist (p q : S3) : ‖p.v - q.v‖ ≤ dist p q := by
  refine (pow_le_pow_iff_left₀ (norm_nonneg _) dist_nonneg two_ne_zero).1 ?_
  rw [norm_sub_sq]
  linarith [one_sub_sq_div_two_le_cos (x := dist p q)]

end S3

end QOU.FluidDynamics
