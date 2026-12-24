/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.BilVecSelf

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `eq_of_vec`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem eq_of_vec {p q : H3} (h : coneVec p = coneVec q) : p = q := by
  have := bil_vec p q
  rw [h, bil_vec_self] at this
  by_contra n
  exact (Real.one_lt_cosh.2 (dist_pos.2 n).ne').ne this

end

end QOU.TaylorWoodward
