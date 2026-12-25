import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle.ExistsHullDisjointOfNear
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# `ThinTriangle`, step 3 of 7: `exists_triangle_disjoint_of_near`

Split from `QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_triangle_disjoint_of_near
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **A triangle keeps missing a closed set when its vertices move a little.** -/
theorem exists_triangle_disjoint_of_near {a b c : E} {K : Set E} (hK : IsClosed K)
    (h : Disjoint (convexHull ℝ {a, b, c}) K) :
    ∃ ε, 0 < ε ∧ ∀ a' b' c' : E, dist a' a < ε → dist b' b < ε → dist c' c < ε →
      Disjoint (convexHull ℝ {a', b', c'}) K := by
  have hfin : ({a, b, c} : Set E).Finite := by simp
  obtain ⟨ε, hε, hP⟩ := exists_hull_disjoint_of_near (hfin.isCompact_convexHull (𝕜 := ℝ))
    (convex_convexHull ℝ _) hK h
  refine ⟨ε, hε, fun a' b' c' ha hb hc => hP _ ?_⟩
  intro p hp
  rcases hp with rfl | rfl | rfl
  · exact ⟨a, subset_convexHull ℝ _ (by simp), ha⟩
  · exact ⟨b, subset_convexHull ℝ _ (by simp), hb⟩
  · exact ⟨c, subset_convexHull ℝ _ (by simp), hc⟩
end QOU.MathlibExt.PL
