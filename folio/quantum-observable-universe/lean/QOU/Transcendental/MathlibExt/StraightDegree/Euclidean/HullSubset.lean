import QOU.Transcendental.MathlibExt.StraightDegree.Euclidean.Geometry
import Mathlib.Analysis.Convex.Combination

/-!
# Hulls are convex hulls

Archimedean step: T3 hull_subset

The hull of finitely many points in the sense of the geometry lies in their convex hull.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle
  MathlibExt.AffineCoordinates

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (b : Basis (Fin d) ℝ E)
  [FiniteDimensional ℝ E]

/-- The hull of finitely many points lies in their convex hull. -/
theorem hull_subset {ι : Type*} [Fintype ι] (v : ι → E) :
    (geom b).hull v ⊆ convexHull ℝ (range v) := by
  rintro x ⟨r, hr, c, hc, h⟩
  have h0 : r = ∑ i, c i := by simpa [geom, lift] using congrFun h 0
  have h1 : x = ∑ i, (r⁻¹ * c i) • v i := by
    have h2 : r • x = ∑ i, c i • v i := b.equivFun.injective (funext fun j => by
      have := congrFun h j.succ
      simpa [geom, lift, Finset.sum_apply] using this)
    simp only [MulAction.mul_smul, ← Finset.smul_sum]
    rw [← h2, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
  rw [h1]
  refine (convex_convexHull ℝ _).sum_mem (fun i _ => mul_nonneg (inv_nonneg.2 hr.le) (hc i)) ?_
    fun i _ => subset_convexHull ℝ _ ⟨i, rfl⟩
  rw [← Finset.mul_sum, ← h0, inv_mul_cancel₀ hr.ne']

end MathlibExt.StraightDegree.Euclidean
