import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.NormE

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `inner_ee`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `inner_ee`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_ee : ⟪e, e⟫ = 1 := by rw [real_inner_self_eq_norm_sq, norm_e, one_pow]

end QOU.FluidDynamics.H3
