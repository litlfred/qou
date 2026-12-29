import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: definitions

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The axis of the rotation from `x` to `y`: half way between the directions at the two ends. -/
noncomputable def axis (x y : H3) : T3 := pos' y - pos' x + (2 * x.t) • e

end QOU.FluidDynamics.H3
