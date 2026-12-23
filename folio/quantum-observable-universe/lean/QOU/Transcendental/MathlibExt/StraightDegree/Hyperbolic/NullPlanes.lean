import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Geometry
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs

/-!
# Hyperbolic planes are null

Archimedean step: T3 nullPlanes

Planes have volume zero in hyperbolic 3-space.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- Hyperbolic planes have volume zero. -/
theorem nullPlanes : geom.NullPlanes H3.vol := fun ψ hψ => by
  have h : (fun i => ψ (eV i)) ≠ 0 := fun h => hψ (LinearMap.ext fun Y => by
    rw [← lin_eq_dual ψ Y, h]; simp [lin])
  exact measure_mono_null (fun p hp => (lin_eq_dual ψ _).trans hp) (vol_lin_null h)

end MathlibExt.StraightDegree.Hyperbolic
