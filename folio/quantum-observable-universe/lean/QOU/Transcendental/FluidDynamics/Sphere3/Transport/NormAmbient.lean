import QOU.Transcendental.FluidDynamics.Sphere3.Transport.AmbientApply
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.OneAddNe

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `norm_ambient`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `norm_ambient`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_ambient {x y : S3} (h : y.v ≠ -x.v) {v : E4} (hv : ⟪x.v, v⟫ = 0) :
    ‖ambient x.v y.v v‖ = ‖v‖ := by
  have h1 := one_add_ne h
  refine (pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero).1 ?_
  have h2 : ‖x.v + y.v‖ ^ 2 = 2 * (1 + ⟪x.v, y.v⟫) := by
    rw [@norm_add_sq_real, x.norm_v, y.norm_v]; ring
  rw [ambient_apply, @norm_sub_sq_real, norm_smul, mul_pow, h2, inner_smul_right, inner_add_right,
    real_inner_comm y.v v, real_inner_comm x.v v, hv, Real.norm_eq_abs, sq_abs]
  field_simp
  ring

end QOU.FluidDynamics.S3
