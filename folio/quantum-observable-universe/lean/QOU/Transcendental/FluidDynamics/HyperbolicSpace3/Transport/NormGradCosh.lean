import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.InnerEAxis
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CoshDistAxis
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.GradCosh

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `norm_gradCosh`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `norm_gradCosh`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_gradCosh (x y : H3) : ‖gradCosh x y‖ = sinh (dist x y) := by
  have hx := x.pos
  have hy := y.pos
  have h : ‖gradCosh x y‖ ^ 2 = sinh (dist x y) ^ 2 := by
    rw [sinh_sq, cosh_dist_axis, gradCosh, norm_smul, mul_pow, @norm_sub_sq_real, inner_smul_right,
      real_inner_comm, inner_e_axis, norm_smul, norm_e, Real.norm_eq_abs, Real.norm_eq_abs, mul_one,
      sq_abs, sq_abs]
    field_simp
    ring
  exact (pow_left_inj₀ (norm_nonneg _) (sinh_nonneg_iff.2 dist_nonneg) two_ne_zero).1 h

end QOU.FluidDynamics.H3
