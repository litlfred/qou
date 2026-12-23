import QOU.Transcendental.FluidDynamics.Sphere3.Metric.InstMetricSpace

/-!
# The unit 3-sphere with its geodesic distance: `v_injective`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `v_injective`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

lemma v_injective : Function.Injective v := fun _ _ h => S3.ext h

end S3

end QOU.FluidDynamics
