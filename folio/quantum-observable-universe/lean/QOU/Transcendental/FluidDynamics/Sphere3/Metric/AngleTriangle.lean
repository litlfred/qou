import QOU.Transcendental.FluidDynamics.Sphere3.Metric.Defs
import QOU.Transcendental.Knot.FenchelPolygon

/-!
# The unit 3-sphere with its geodesic distance: `angle_triangle`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `angle_triangle`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- The triangle inequality for angles of unit vectors. -/
lemma angle_triangle {x y z : E4} (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) (hz : ‖z‖ = 1) :
    angle x z ≤ angle x y + angle y z :=
  QOU.Transcendental.Knot.FenchelPolygon.angle_le_angle_add_angle_of_unit hx hy hz

end S3

end QOU.FluidDynamics
