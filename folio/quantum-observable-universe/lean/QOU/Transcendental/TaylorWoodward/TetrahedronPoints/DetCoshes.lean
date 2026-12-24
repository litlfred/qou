/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.CoshesEdges

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `det_coshes`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

theorem det_coshes (y : EdgeSpace) : LinearMap.det (comb (coshes y)) = -gram y := by
  rw [det_comb]; simp [coshes, gram]
  ring

end

end QOU.TaylorWoodward
