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

/-- The curve `γ` has the frame velocity `u` at the time `s`. -/
def FrameVel (γ : ℝ → S3) (u : T3) (s : ℝ) : Prop :=
  HasDerivAt (fun r => (γ r).v) (frame (γ s).v u) s

end QOU.FluidDynamics.S3
