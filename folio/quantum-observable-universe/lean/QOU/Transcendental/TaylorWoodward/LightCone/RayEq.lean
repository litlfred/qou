/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightConeSimplex
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone

The point `p` of the half-space is the vector `coneVec p` of the light cone, and `cosh (dist p q)` is the product of
`coneVec p` and `coneVec q` (`bil_vec`). A point lies between `x` and `y` exactly when its vector is a combination of
`coneVec x` and `coneVec y` with nonnegative coefficients (`between_of_comb`, `comb_of_between`).
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

/-- the vector of a point -/
def coneVec (p : H3) : Fin 4 → ℝ := p.t⁻¹ • halfRay (H3.coords p)

theorem ray_eq (p : H3) : halfRay (H3.coords p) = p.t • coneVec p := by
  rw [coneVec, smul_smul, mul_inv_cancel₀ p.pos.ne', one_smul]

end

end QOU.TaylorWoodward
