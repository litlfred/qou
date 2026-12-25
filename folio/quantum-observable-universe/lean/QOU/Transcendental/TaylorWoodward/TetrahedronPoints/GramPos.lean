/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.VolPoints

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `gram_pos`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

theorem gram_pos {p : Fin 4 → H3} (h : gram (edges p) ≠ 0) : 0 < gram (edges p) := by
  have d := det_coshes (edges p)
  rw [coshes_edges] at d
  have := det_products (P := fun i => coneVec (p i)) (G := coshDist p) fun i j => bil_vec _ _
  rw [d] at this
  refine lt_of_le_of_ne ?_ (Ne.symm h)
  nlinarith [sq_nonneg (LinearMap.det (comb fun i => coneVec (p i)))]

end

end QOU.TaylorWoodward
