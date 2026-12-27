import QOU.Transcendental.FluidDynamics.Sphere3.Metric.Defs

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

noncomputable instance : Dist S3 := ⟨fun p q => angle p.v q.v⟩

end S3

end QOU.FluidDynamics
