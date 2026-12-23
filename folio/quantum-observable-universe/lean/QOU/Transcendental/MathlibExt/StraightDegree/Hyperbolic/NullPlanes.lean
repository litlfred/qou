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
  refine measure_mono_null (fun p hp => ?_) (vol_lin_null hψ)
  have h : ∑ i : Fin 4, rowV (liftH p) i * ψ i = 0 := hp
  rw [Fin.sum_univ_four] at h
  have h' : (‖p.z‖ ^ 2 + p.t ^ 2) * ψ 0 + p.z.re * ψ 1 + p.z.im * ψ 2 + 1 * ψ 3 = 0 := h
  show ψ 0 * (‖p.z‖ ^ 2 + p.t ^ 2) + ψ 1 * p.z.re + ψ 2 * p.z.im + ψ 3 * 1 = 0
  linear_combination h'

end MathlibExt.StraightDegree.Hyperbolic
