import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CovDeriv

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `covDeriv_torsion`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `covDeriv_torsion`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

/-- The connection has no torsion: on frame fields its antisymmetric part is the bracket. -/
theorem covDeriv_torsion (u w : T3) :
    covDeriv u w 0 - covDeriv w u 0 = ⟪e, u⟫ • w - ⟪e, w⟫ • u := by
  rw [covDeriv, covDeriv, real_inner_comm]; abel

end QOU.FluidDynamics.H3
