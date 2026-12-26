/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.GramPos

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `dist_pos'`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

theorem dist_pos' {p : Fin 4 → H3} (h : gram (edges p) ≠ 0) {i j : Fin 4} (hij : i ≠ j) : 0 < dist (p i) (p j) := by
  refine dist_pos.2 fun e => h ?_
  have d := det_coshes (edges p)
  rw [coshes_edges, det_comb_eq_zero hij (funext fun k => by simp [coshDist, e])] at d
  linarith

end

end QOU.TaylorWoodward
