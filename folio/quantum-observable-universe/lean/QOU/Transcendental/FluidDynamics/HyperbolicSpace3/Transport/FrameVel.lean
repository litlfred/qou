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

/-- The curve `γ` has the frame velocity `u` at the time `s`. -/
def FrameVel (γ : ℝ → H3) (u : T3) (s : ℝ) : Prop :=
  HasDerivAt (fun r => pos' (γ r)) ((γ s).t • u) s

end QOU.FluidDynamics.H3
