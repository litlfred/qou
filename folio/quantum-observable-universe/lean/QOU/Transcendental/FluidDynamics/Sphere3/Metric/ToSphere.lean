import QOU.Transcendental.FluidDynamics.Sphere3.Metric.InstMetricSpace

/-!
# The unit 3-sphere with its geodesic distance: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

/-- The point of Mathlib's sphere. -/
def toSphere (p : S3) : Metric.sphere (0 : E4) 1 := ⟨p.v, by rw [mem_sphere_zero_iff_norm, p.norm_v]⟩

end S3

end QOU.FluidDynamics
