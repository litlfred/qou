import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.Defs

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `inner_e_pos`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `inner_e_pos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

lemma inner_e_pos (p : H3) : ⟪e, pos' p⟫ = p.t := by
  simp [e, pos', PiLp.inner_apply, Fin.sum_univ_three]

end QOU.FluidDynamics.H3
