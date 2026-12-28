import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Ambient

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `ambient_apply`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `ambient_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma ambient_apply (x y v : E4) :
    ambient x y v = v - (⟪y, v⟫ / (1 + ⟪x, y⟫)) • (x + y) := rfl

end QOU.FluidDynamics.S3
