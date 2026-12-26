/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.RayEq

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `vec_zero_pos`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem vec_zero_pos (p : H3) : 0 < coneVec p 0 := by
  have := p.pos
  simp only [coneVec, halfRay, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, mul_one]; positivity

end

end QOU.TaylorWoodward
