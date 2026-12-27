import QOU.Transcendental.FluidDynamics.Sphere3.Metric.ToSphere

/-!
# The unit 3-sphere with its geodesic distance: `toSphere_surjective`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Metric`.

Archimedean step: T3 `toSphere_surjective`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Topology Set InnerProductGeometry Real

namespace QOU.FluidDynamics

local notation "⟪" x ", " y "⟫" => inner ℝ x y

namespace S3

lemma toSphere_surjective : Function.Surjective toSphere := fun x =>
  ⟨⟨x, mem_sphere_zero_iff_norm.1 x.2⟩, rfl⟩

end S3

end QOU.FluidDynamics
