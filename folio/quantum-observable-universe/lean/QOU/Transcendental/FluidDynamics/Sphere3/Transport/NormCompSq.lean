import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerComp
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.FrameComp

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `norm_comp_sq`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `norm_comp_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_comp_sq {y : E4} (hy : ‖y‖ = 1) (w : E4) : ‖comp y w‖ ^ 2 = ‖w‖ ^ 2 - ⟪y, w⟫ ^ 2 := by
  rw [← real_inner_self_eq_norm_sq, inner_comp, frame_comp hy, inner_sub_right, inner_smul_right,
    real_inner_self_eq_norm_sq, real_inner_comm]; ring

end QOU.FluidDynamics.S3
