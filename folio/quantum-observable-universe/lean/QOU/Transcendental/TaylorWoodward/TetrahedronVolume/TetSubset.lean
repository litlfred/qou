/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.VertexMem

set_option autoImplicit false

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral: `tet_subset`
-/

namespace QOU.TaylorWoodward

open Set MathlibExt.LightCone MathlibExt.OrthantGaussian QOU.FluidDynamics MeasureTheory

open scoped ENNReal

noncomputable section

variable {p : Fin 4 → H3}

theorem tet_subset (p : Fin 4 → H3) : tet p ⊆ coneSet p closedOrthant :=
  sInter_subset_of_mem ⟨closed_convex p, vertex_mem p⟩

end

end QOU.TaylorWoodward
