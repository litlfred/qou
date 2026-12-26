import QOU.Transcendental.MathlibExt.StraightDegree.Hyperbolic.Geometry

/-!
# The hulls are the geodesic simplices

Archimedean step: T3 hull_eq

The hull of four points of `H³` in the sense of the geometry is their geodesic simplex.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Hyperbolic

open Set Filter Topology MeasureTheory QOU.FluidDynamics QOU.HyperbolicVolume
  MathlibExt.OrderedConeCocycle

/-- The hulls of this geometry are the geodesic simplices. -/
theorem hull_eq (v : Fin 4 → H3) : geom.hull v = geodSimplex (Sum.inl ∘ v) := by
  ext p
  constructor
  · rintro ⟨r, hr, c, hc, h⟩
    refine ⟨fun i => r⁻¹ * c i, fun i => mul_nonneg (inv_nonneg.2 hr.le) (hc i), ?_⟩
    rw [show liftH p = r⁻¹ • r • liftH p by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]]
    refine (congrArg _ h).trans ?_
    rw [Finset.smul_sum]
    exact Finset.sum_congr rfl fun i _ => smul_smul _ _ _
  · rintro ⟨μ, hμ, h⟩
    exact ⟨1, one_pos, μ, hμ, (one_smul ℝ _).trans h⟩

end MathlibExt.StraightDegree.Hyperbolic
