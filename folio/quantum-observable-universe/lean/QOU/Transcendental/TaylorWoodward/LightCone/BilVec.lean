/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.VecZeroPos

set_option autoImplicit false

/-!
# Segments of hyperbolic space in the light cone: `bil_vec`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone QOU.FluidDynamics

noncomputable section

theorem bil_vec (p q : H3) : bil (1 / 2) (coneVec p) (coneVec q) = Real.cosh (dist p q) := by
  have hp := p.pos
  have hq := q.pos
  rw [H3.cosh_dist, Complex.sq_norm, Complex.normSq_apply]
  simp [bil, coneVec, halfRay, H3.coords, Complex.sq_norm, Complex.normSq_apply]
  field_simp
  ring

end

end QOU.TaylorWoodward
