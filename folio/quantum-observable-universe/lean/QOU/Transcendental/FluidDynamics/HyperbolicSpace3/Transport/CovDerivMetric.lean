import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport.CovDeriv

/-!
# Parallel transport and the gradient of the distance in hyperbolic 3-space: `covDeriv_metric`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport`.

Archimedean step: T3 `covDeriv_metric`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*.
-/

set_option autoImplicit false

open Real

namespace QOU.FluidDynamics.H3

local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable {γ : ℝ → H3} {u : T3} {s : ℝ}

/-- The connection is metric. -/
theorem covDeriv_metric (u a a' b b' : T3) :
    ⟪covDeriv u a a', b⟫ + ⟪a, covDeriv u b b'⟫ = ⟪a', b⟫ + ⟪a, b'⟫ := by
  simp only [covDeriv, inner_add_left, inner_sub_left, inner_add_right, inner_sub_right,
    inner_smul_right, real_inner_smul_left]
  rw [real_inner_comm a e, real_inner_comm a u]; ring

end QOU.FluidDynamics.H3
