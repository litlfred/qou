import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.HullEq
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# Geodesic simplices have finite volume

Archimedean step: T3 finHull

Each geodesic simplex of `H³` has finite volume.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- Geodesic simplices have finite volume. -/
theorem finHull : geom.FinHull H3.vol := fun v => by
  rw [hull_eq]; exact (vol_geodSimplex_lt_top _).ne

end MathlibExt.StraightDegree.Hyperbolic
