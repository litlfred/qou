import QOU.Transcendental.MassTheory.TotallyGeodesicFaces.DistZeroSq

/-!
# `TotallyGeodesicFaces`, step 7 of 7: `hemisphere_isTotallyGeodesic`

Split from `QOU.Transcendental.MassTheory.TotallyGeodesicFaces` so that each module carries one archimedean step.
The file's overview is in `TotallyGeodesicFaces.lean`. Statement and proof unchanged.

Archimedean step: T3 hemisphere_isTotallyGeodesic
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric EuclideanGeometry
open scoped RealInnerProductSpace

/-- **The corpus hemisphere is totally geodesic** (conditional on the geodesic-
uniqueness wall `HypMinimizerUnique`), for any radius `R > 0` — the exact
hemispherical face the ideal tetrahedron intersects.

DERIVED from the boundary inversion in the sphere of radius `R` centred at the
origin (`c = 0`, which lies on `∂H³`): its fixed set is that Euclidean sphere, and
a minimiser between two `H³` points stays in `H³` (`z > 0`), so it stays in the
hemisphere `sphere ∩ {z > 0}`. -/
theorem hemisphere_isTotallyGeodesic [HypMinimizerUnique] {R : ℝ} (hR : 0 < R) :
    IsTotallyGeodesic (hemisphereE R) := by
  intro x hx y hy γ hγ t ht
  -- endpoints lie on the sphere ‖·‖ = R, hence are fixed by the inversion.
  have hxsphere : x ∈ Metric.sphere (0 : E) R := by
    rw [Metric.mem_sphere]
    have hd2 : (dist x (0 : E)) ^ 2 = R ^ 2 := by rw [dist_zero_sq]; exact (mem_hemisphereE.mp hx).1
    have hd : 0 ≤ dist x (0 : E) := dist_nonneg
    have e : |dist x (0 : E)| = |R| := by rw [← Real.sqrt_sq_eq_abs, ← Real.sqrt_sq_eq_abs, hd2]
    rwa [abs_of_nonneg hd, abs_of_nonneg hR.le] at e
  have hysphere : y ∈ Metric.sphere (0 : E) R := by
    rw [Metric.mem_sphere]
    have hd2 : (dist y (0 : E)) ^ 2 = R ^ 2 := by rw [dist_zero_sq]; exact (mem_hemisphereE.mp hy).1
    have hd : 0 ≤ dist y (0 : E) := dist_nonneg
    have e : |dist y (0 : E)| = |R| := by rw [← Real.sqrt_sq_eq_abs, ← Real.sqrt_sq_eq_abs, hd2]
    rwa [abs_of_nonneg hd, abs_of_nonneg hR.le] at e
  have hfx : inversion (0 : E) R x = x := inversion_of_mem_sphere hxsphere
  have hfy : inversion (0 : E) R y = y := inversion_of_mem_sphere hysphere
  -- the fixed set of the inversion is totally geodesic.
  have hfix : inversion (0 : E) R (γ t) = γ t :=
    fixedSet_isTotallyGeodesic (boundaryInversionIsom zero_apply_two hR) hfx hfy hγ ht
  -- from the fixed point, recover the sphere equation on `γ t`.
  have hgt_upper : γ t ∈ upperH := hγ.admissible.mem t ht
  have hz : 0 < (γ t) 2 := hgt_upper
  have hne : γ t ≠ (0 : E) := by
    intro h
    have hz' := hz; rw [h, zero_apply_two] at hz'; exact absurd hz' (lt_irrefl 0)
  have hdc : dist (inversion (0 : E) R (γ t)) (0 : E) = R ^ 2 / dist (γ t) (0 : E) :=
    dist_inversion_center (0 : E) (γ t) R
  rw [hfix] at hdc
  have hdpos : 0 < dist (γ t) (0 : E) := dist_pos.mpr hne
  -- dist = R²/dist ⇒ dist² = R² ⇒ dist = R.
  have hdsq : (dist (γ t) (0 : E)) ^ 2 = R ^ 2 := by
    have hne' : dist (γ t) (0 : E) ≠ 0 := ne_of_gt hdpos
    field_simp [hne'] at hdc
    nlinarith [hdc]
  have hspheq : (γ t) 0 ^ 2 + (γ t) 1 ^ 2 + (γ t) 2 ^ 2 = R ^ 2 := by
    rw [← dist_zero_sq]; exact hdsq
  exact mem_hemisphereE.mpr ⟨hspheq, hz⟩

end QOU.Archimedean
