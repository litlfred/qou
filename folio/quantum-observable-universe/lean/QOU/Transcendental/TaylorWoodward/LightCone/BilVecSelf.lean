/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.BilVec

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `bil_vec_self`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem bil_vec_self (p : H3) : bil (1 / 2) (coneVec p) (coneVec p) = 1 := by rw [bil_vec, dist_self, Real.cosh_zero]

end

end QOU.TaylorWoodward
