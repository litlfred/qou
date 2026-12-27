import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Inner4
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Inner3

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `inner_comp`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `inner_comp`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- `comp y` is the transpose of `frame y`. -/
lemma inner_comp (y w : E4) (a : T3) : ⟪comp y w, a⟫ = ⟪w, frame y a⟫ := by
  rw [inner3, inner4]; simp [comp, frame]; ring

end QOU.FluidDynamics.S3
