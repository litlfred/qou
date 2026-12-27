import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerComp
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.CompSelf

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `inner_frame`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `inner_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_frame (y : E4) (a : T3) : ⟪y, frame y a⟫ = 0 := by
  rw [← inner_comp, comp_self, inner_zero_left]

end QOU.FluidDynamics.S3
