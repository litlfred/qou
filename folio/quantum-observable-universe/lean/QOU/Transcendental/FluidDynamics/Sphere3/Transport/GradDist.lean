import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The gradient of `d(x, ·)` at `y`, in the frame; an arbitrary unit vector if `y = -x`. -/
noncomputable def gradDist (x y : S3) : T3 :=
  if ⟪x.v, y.v⟫ = -1 then EuclideanSpace.single 0 1 else (sin (dist x y))⁻¹ • comp y.v (-x.v)

end QOU.FluidDynamics.S3
