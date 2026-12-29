import QOU.Transcendental.FluidDynamics.Sphere3.Transport.TransportApply

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `transport_self`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `transport_self`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

theorem transport_self (x : S3) : transport x x = LinearIsometryEquiv.refl ℝ T3 := by
  have h : x.v ≠ -x.v := fun h => by
    have h1 : x.v = 0 := by
      rw [← sub_eq_zero, sub_neg_eq_add, ← two_smul ℝ] at h
      exact (smul_eq_zero.mp h).resolve_left two_ne_zero
    have := x.norm_v
    rw [h1, norm_zero] at this; exact zero_ne_one this
  ext1 a
  rw [transport_apply h, ambient_apply, inner_frame, zero_div, zero_smul, sub_zero,
    comp_frame x.norm_v]; rfl

end QOU.FluidDynamics.S3
