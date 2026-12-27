import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.InnerEPos
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVel

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `FrameVel.height`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `FrameVel.height`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

lemma FrameVel.height (h : FrameVel γ u s) :
    HasDerivAt (fun r => (γ r).t) ((γ s).t * ⟪e, u⟫) s := by
  have h1 := (hasDerivAt_const s e).inner ℝ h
  simp only [inner_zero_left, add_zero, inner_smul_right, inner_e_pos] at h1
  exact h1

end QOU.FluidDynamics.H3
