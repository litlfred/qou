import QOU.Transcendental.FluidDynamics.Sphere3.Transport.TransportApply

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `frame_transport`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `frame_transport`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- The transported vector, seen in `ℝ⁴`. -/
theorem frame_transport {x y : S3} (h : y.v ≠ -x.v) (a : T3) :
    frame y.v (transport y x a) = ambient x.v y.v (frame x.v a) := by
  rw [transport_apply h, frame_comp y.norm_v, inner_ambient h, zero_smul, sub_zero]

end QOU.FluidDynamics.S3
