import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Axis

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

/-- The gradient of `cosh d(x, ·)` at `y`. -/
noncomputable def gradCosh (x y : H3) : T3 :=
  x.t⁻¹ • (axis x y - (‖axis x y‖ ^ 2 / (2 * y.t)) • e)

/-- The gradient of `d(x, ·)` at `y`. -/
noncomputable def gradDist (x y : H3) : T3 := ‖gradCosh x y‖⁻¹ • gradCosh x y

end QOU.FluidDynamics.H3
