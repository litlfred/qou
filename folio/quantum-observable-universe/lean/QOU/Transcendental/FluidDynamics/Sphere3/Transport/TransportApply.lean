import QOU.Transcendental.FluidDynamics.Sphere3.Transport.TransportIso

/-!
# Parallel transport and the gradient of the distance in the 3-sphere: `transport_apply`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Transport`.

Archimedean step: T3 `transport_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma transport_apply {x y : S3} (h : y.v ≠ -x.v) (a : T3) :
    transport y x a = comp y.v (ambient x.v y.v (frame x.v a)) := by
  rw [transport, dif_neg fun h1 => h ((inner_eq_neg_one_iff _ _).1 h1)]; rfl

end QOU.FluidDynamics.S3
