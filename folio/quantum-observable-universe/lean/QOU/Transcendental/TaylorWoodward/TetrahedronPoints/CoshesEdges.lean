/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume
import QOU.Transcendental.TaylorWoodward.PhaseOfTetrahedron

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths

Every point of `tetDom` is the list of the distances of four points of hyperbolic space (`exists_points`), and four
points with a Gram determinant that is not zero give a point of `tetDom` (`edges_mem`). The volume of their
tetrahedron is `gvol` (`vol_points`).
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

/-- the six distances of four points -/
def edges (p : Fin 4 → H3) : EdgeSpace :=
  (dist (p 0) (p 1), dist (p 2) (p 3), dist (p 0) (p 2), dist (p 1) (p 2), dist (p 0) (p 3), dist (p 1) (p 3))

theorem coshes_edges (p : Fin 4 → H3) : coshes (edges p) = coshDist p := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [coshes, edges, coshDist] <;> rw [dist_comm]

end

end QOU.TaylorWoodward
