import QOU.Transcendental.FluidDynamics.Sphere3.Transport.AmbientApply
import QOU.Transcendental.FluidDynamics.Sphere3.Transport.OneAddNe

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `inner_ambient`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `inner_ambient`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The transported vector is tangent at `y`. -/
lemma inner_ambient {x y : S3} (h : y.v ≠ -x.v) (v : E4) : ⟪y.v, ambient x.v y.v v⟫ = 0 := by
  have h1 := one_add_ne h
  rw [ambient_apply, inner_sub_right, inner_smul_right, inner_add_right, real_inner_self_eq_norm_sq,
    y.norm_v, real_inner_comm x.v y.v, one_pow, add_comm ⟪x.v, y.v⟫ 1, div_mul_cancel₀ _ h1, sub_self]

end QOU.FluidDynamics.S3
