import QOU.Transcendental.FluidDynamics.Sphere3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- Parallel transport from `x` to `y` in `ℝ⁴`. -/
noncomputable def ambient (x y : E4) : E4 →ₗ[ℝ] E4 where
  toFun v := v - (⟪y, v⟫ / (1 + ⟪x, y⟫)) • (x + y)
  map_add' a b := by rw [inner_add_right, add_div, add_smul]; abel
  map_smul' c a := by
    rw [inner_smul_right, mul_div_assoc, mul_smul, smul_sub]; rfl

end QOU.FluidDynamics.S3
