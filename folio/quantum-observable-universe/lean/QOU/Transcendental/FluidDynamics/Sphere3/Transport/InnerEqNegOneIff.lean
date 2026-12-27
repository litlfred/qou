import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `inner_eq_neg_one_iff`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `inner_eq_neg_one_iff`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_eq_neg_one_iff (x y : S3) : ⟪x.v, y.v⟫ = -1 ↔ y.v = -x.v := by
  constructor
  · intro h
    have h1 : ‖y.v + x.v‖ ^ 2 = 0 := by
      rw [@norm_add_sq_real, real_inner_comm, h, x.norm_v, y.norm_v]; norm_num
    exact eq_neg_of_add_eq_zero_left (norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h1))
  · intro h
    rw [h, inner_neg_right, real_inner_self_eq_norm_sq, x.norm_v, one_pow]

end QOU.FluidDynamics.S3
