import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.FrameVelAxis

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
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

/-- **Parallel transport** from `x` to `y` along the geodesic, in the frame. -/
noncomputable def transport (y x : H3) : T3 ≃ₗᵢ[ℝ] T3 :=
  (Submodule.reflection (Submodule.span ℝ {e})).trans
    (Submodule.reflection (Submodule.span ℝ {axis x y}))

/-- The half-turn about `e`. -/
noncomputable def flip (v : T3) : T3 := (2 * ⟪e, v⟫) • e - v

end QOU.FluidDynamics.H3
