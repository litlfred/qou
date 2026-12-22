import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle.ExistsThickeningDisjoint
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# `ThinTriangle`, step 2 of 7: `exists_hull_disjoint_of_near`

Split from `QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_hull_disjoint_of_near
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Moving the points that span a hull.** If a compact convex `S` misses a closed `K`, there
is `ε > 0` such that the convex hull of any set of points, each within `ε` of `S`, misses `K`. -/
theorem exists_hull_disjoint_of_near {S K : Set E} (hS : IsCompact S) (hSc : Convex ℝ S)
    (hK : IsClosed K) (h : Disjoint S K) :
    ∃ ε, 0 < ε ∧ ∀ P : Set E, (∀ p ∈ P, ∃ s ∈ S, dist p s < ε) →
      Disjoint (convexHull ℝ P) K := by
  obtain ⟨δ, hδ, hd⟩ := exists_thickening_disjoint hS hK h
  refine ⟨δ, hδ, fun P hP => hd.mono_left ?_⟩
  refine convexHull_min (fun p hp => ?_) (hSc.thickening δ)
  exact mem_thickening_iff.mpr (hP p hp)
end QOU.MathlibExt.PL
