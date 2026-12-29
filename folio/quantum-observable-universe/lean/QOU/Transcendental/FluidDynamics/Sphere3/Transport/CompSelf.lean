import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `comp_self`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `comp_self`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma comp_self (y : E4) : comp y y = 0 := by
  ext i; fin_cases i <;> simp [comp] <;> ring

end QOU.FluidDynamics.S3
