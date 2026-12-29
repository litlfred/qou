import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormGradCosh

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `norm_gradDist`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `norm_gradDist`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

theorem norm_gradDist {x y : H3} (h : x ≠ y) : ‖gradDist x y‖ = 1 := by
  have : ‖gradCosh x y‖ ≠ 0 := by
    rw [norm_gradCosh]; exact (sinh_pos_iff.2 (dist_pos.2 h)).ne'
  rw [gradDist, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ this]

end QOU.FluidDynamics.H3
