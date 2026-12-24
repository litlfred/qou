/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.DetCoshes

set_option autoImplicit false

/-!
# Tetrahedra with given edge lengths: `vol_points`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics EdgeSpace

noncomputable section

/-- **the volume of the tetrahedron** -/
theorem vol_points {p : Fin 4 → H3} (h : 0 < gram (edges p)) : (H3.vol (tet p)).toReal = gvol (edges p) := by
  have d := det_coshes (edges p)
  rw [coshes_edges] at d
  rw [vol_tet p h d, ENNReal.toReal_ofReal (by have := mass_nonneg (coshDist p); positivity), gvol, coshes_edges]

end

end QOU.TaylorWoodward
