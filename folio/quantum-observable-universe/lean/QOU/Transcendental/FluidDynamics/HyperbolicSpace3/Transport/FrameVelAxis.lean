import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Axis
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVel

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `FrameVel.axis`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `FrameVel.axis`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

lemma FrameVel.axis (h : FrameVel γ u s) (x : H3) :
    HasDerivAt (fun r => axis x (γ r)) ((γ s).t • u) s :=
  (h.sub_const _).add_const _

end QOU.FluidDynamics.H3
