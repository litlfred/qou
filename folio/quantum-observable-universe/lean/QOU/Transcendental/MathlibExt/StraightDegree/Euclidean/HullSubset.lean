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

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  (hr : finrank ℝ E = d) (ω : (ℝ × E) [⋀^Fin (d + 1)]→ₗ[ℝ] ℝ) (hω : ω ≠ 0)

/-- The hull of finitely many points lies in their convex hull. -/
theorem hull_subset {ι : Type*} [Fintype ι] (v : ι → E) :
    (geom hr ω hω).hull v ⊆ convexHull ℝ (range v) := by
  rintro x ⟨r, hr, c, hc, h⟩
  have h0 : r = ∑ i, c i := by simpa [geom] using congrArg (LinearMap.fst ℝ ℝ E) h
  have h2 : r • x = ∑ i, c i • v i := by simpa [geom] using congrArg (LinearMap.snd ℝ ℝ E) h
  have h1 : x = ∑ i, (r⁻¹ * c i) • v i := by
    simp only [MulAction.mul_smul, ← Finset.smul_sum]
    rw [← h2, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
  rw [h1]
  refine (convex_convexHull ℝ _).sum_mem (fun i _ => mul_nonneg (inv_nonneg.2 hr.le) (hc i)) ?_
    fun i _ => subset_convexHull ℝ _ ⟨i, rfl⟩
  rw [← Finset.mul_sum, ← h0, inv_mul_cancel₀ hr.ne']

end MathlibExt.StraightDegree.Euclidean
