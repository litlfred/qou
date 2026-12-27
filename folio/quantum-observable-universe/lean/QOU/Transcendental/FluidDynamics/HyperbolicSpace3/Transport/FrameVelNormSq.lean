import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVelAxis

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `FrameVel.normSq`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `FrameVel.normSq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

lemma FrameVel.normSq (h : FrameVel γ u s) (x : H3) :
    HasDerivAt (fun r => ‖H3.axis x (γ r)‖ ^ 2) (2 * (γ s).t * ⟪H3.axis x (γ s), u⟫) s := by
  have h1 := (h.axis x).norm_sq
  rw [inner_smul_right, ← mul_assoc] at h1
  exact h1

end QOU.FluidDynamics.H3
