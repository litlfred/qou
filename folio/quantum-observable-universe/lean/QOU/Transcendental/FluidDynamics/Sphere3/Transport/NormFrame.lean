import QOU.Transcendental.FluidDynamics.Sphere3.Transport.InnerComp
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.CompFrame

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `norm_frame`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `norm_frame`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_frame {y : E4} (hy : ‖y‖ = 1) (a : T3) : ‖frame y a‖ = ‖a‖ := by
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  rw [← real_inner_self_eq_norm_sq, ← inner_comp, comp_frame hy, real_inner_self_eq_norm_sq]

end QOU.FluidDynamics.S3
