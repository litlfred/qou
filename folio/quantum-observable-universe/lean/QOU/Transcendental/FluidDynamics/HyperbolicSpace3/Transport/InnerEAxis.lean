import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormE
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.InnerEPos
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Axis

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `inner_e_axis`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `inner_e_axis`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_e_axis (x y : H3) : ⟪e, axis x y⟫ = x.t + y.t := by
  rw [axis, inner_add_right, inner_sub_right, inner_smul_right, inner_e_pos, inner_e_pos,
    real_inner_self_eq_norm_sq, norm_e, one_pow]
  ring

end QOU.FluidDynamics.H3
