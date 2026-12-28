import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormE
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.InnerEPos
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormPosSub
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Axis

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `cosh_dist_axis`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `cosh_dist_axis`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma cosh_dist_axis (x y : H3) :
    cosh (dist x y) = ‖axis x y‖ ^ 2 / (2 * x.t * y.t) - 1 := by
  have hx := x.pos
  have hy := y.pos
  have h1 : ‖axis x y‖ ^ 2 = ‖pos' y - pos' x‖ ^ 2 + 4 * x.t * y.t := by
    rw [axis, @norm_add_sq_real, inner_smul_right, real_inner_comm, inner_sub_right, inner_e_pos,
      inner_e_pos, norm_smul, norm_e, Real.norm_eq_abs, mul_one, sq_abs]
    ring
  rw [cosh_dist, ← norm_pos_sub, h1]
  field_simp
  ring

end QOU.FluidDynamics.H3
