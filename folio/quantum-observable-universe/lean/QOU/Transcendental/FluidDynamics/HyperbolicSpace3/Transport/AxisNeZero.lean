import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.InnerEAxis

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `axis_ne_zero`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `axis_ne_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma axis_ne_zero (x y : H3) : axis x y ≠ 0 := fun h => by
  have h1 := inner_e_axis x y
  have := x.pos
  have := y.pos
  rw [h, inner_zero_right] at h1; linarith

end QOU.FluidDynamics.H3
