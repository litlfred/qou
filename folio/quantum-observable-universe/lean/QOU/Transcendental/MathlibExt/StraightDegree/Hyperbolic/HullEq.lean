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
    refine rowV_inj fun s => ?_
    rw [rowV_fsum]
    have h1 := congrFun h s
    simp only [Pi.smul_apply, smul_eq_mul, Finset.sum_apply] at h1
    have h2 : rowV (liftH p) s = r⁻¹ * (r * rowV (liftH p) s) := by
      rw [← mul_assoc, inv_mul_cancel₀ hr.ne', one_mul]
    rw [h2]
    refine (congrArg _ h1).trans ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => (mul_assoc _ _ _).symm
  · rintro ⟨μ, hμ, h⟩
    refine ⟨1, one_pos, μ, hμ, ?_⟩
    rw [one_smul]
    funext s
    show rowV (liftH p) s = _
    rw [h, rowV_fsum, Finset.sum_apply]
    rfl

end MathlibExt.StraightDegree.Hyperbolic
