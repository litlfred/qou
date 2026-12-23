import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.HullEq

/-!
# Geodesic simplices have volume at most `v₃`

Archimedean step: T3 vol_hull_le

Each geodesic simplex of `H³` has volume at most `v₃ = Cl₂(π/3)`, the volume of the regular ideal simplex.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- Every simplex has volume at most `v₃ = Cl₂(π/3)`. -/
theorem vol_hull_le (v : Fin 4 → H3) :
    H3.vol (geom.hull v) ≤ ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (Real.pi / 3)) := by
  rw [hull_eq, ← blochD_ω_eq_Cl_2]; exact vol_geodSimplex_le _

end MathlibExt.StraightDegree.Hyperbolic
