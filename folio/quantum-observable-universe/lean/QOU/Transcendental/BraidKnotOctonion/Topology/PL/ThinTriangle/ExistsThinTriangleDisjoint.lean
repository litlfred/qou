import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle.ExistsTriangleDisjointOfNear
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# `ThinTriangle`, step 4 of 7: `exists_thin_triangle_disjoint`

Split from `QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_thin_triangle_disjoint
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Thin triangles.** If a closed `K` misses the segment `[a, b]`, then for some `ε > 0` the
triangle `abc` misses `K` whenever `dist c a < ε`. -/
theorem exists_thin_triangle_disjoint {a b : E} {K : Set E} (hK : IsClosed K)
    (h : Disjoint (segment ℝ a b) K) :
    ∃ ε, 0 < ε ∧ ∀ c : E, dist c a < ε → Disjoint (convexHull ℝ {a, b, c}) K := by
  obtain ⟨ε, hε, hP⟩ := exists_hull_disjoint_of_near (by rw [← convexHull_pair]; exact (Set.toFinite _).isCompact_convexHull (𝕜 := ℝ))
    (convex_segment a b) hK h
  refine ⟨ε, hε, fun c hc => hP _ ?_⟩
  intro p hp
  rcases hp with rfl | rfl | rfl
  · exact ⟨p, left_mem_segment ℝ _ _, by simpa using hε⟩
  · exact ⟨p, right_mem_segment ℝ _ _, by simpa using hε⟩
  · exact ⟨a, left_mem_segment ℝ _ _, hc⟩
end QOU.MathlibExt.PL
