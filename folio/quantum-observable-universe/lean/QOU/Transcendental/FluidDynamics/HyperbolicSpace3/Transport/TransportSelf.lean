import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormE
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.TransportApply

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `transport_self`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `transport_self`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

theorem transport_self (x : H3) : transport x x = LinearIsometryEquiv.refl ℝ T3 := by
  ext1 v
  have hx := x.pos
  have ha : axis x x = (2 * x.t) • e := by rw [axis, sub_self, zero_add]
  rw [transport_apply, ha, norm_smul, norm_e, real_inner_smul_left, smul_smul, flip, inner_sub_right,
    inner_smul_right, real_inner_self_eq_norm_sq, norm_e, one_pow, Real.norm_eq_abs, mul_pow, sq_abs, LinearIsometryEquiv.coe_refl,
    id_eq, one_pow, mul_one, mul_one]
  have : 2 * (2 * x.t * (2 * ⟪e, v⟫ * 1 - ⟪e, v⟫)) / (2 * x.t) ^ 2 * (2 * x.t) = 2 * ⟪e, v⟫ := by
    field_simp; ring
  rw [mul_one] at this
  rw [this]; abel

end QOU.FluidDynamics.H3
