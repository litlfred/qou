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
  -- the coefficients of `ψ` in the coordinates
  have hc : ∀ Y : ℝ × ℂ × ℝ, lin (fun i => ψ (eV i)) Y = ψ Y := fun Y => by
    have e : Y = Y.1 • eV 0 + Y.2.1.re • eV 1 + Y.2.1.im • eV 2 + Y.2.2 • eV 3 := by
      refine prod_ext ?_ ?_ ?_ ?_ <;> simp [eV]
    conv_rhs => rw [e]
    simp only [map_add, map_smul, smul_eq_mul, lin]
    ring
  have h : (fun i => ψ (eV i)) ≠ 0 := fun h => hψ (LinearMap.ext fun Y => by
    rw [← hc Y, h]; simp [lin])
  exact measure_mono_null (fun p hp => (hc _).trans hp) (vol_lin_null h)

end MathlibExt.StraightDegree.Hyperbolic
