import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `norm_e`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `norm_e`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma norm_e : ‖e‖ = 1 := by simp [e, EuclideanSpace.norm_eq, Fin.sum_univ_three]

end QOU.FluidDynamics.H3
