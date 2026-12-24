import QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle.ExistsThinTriangleDisjoint
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# `ThinTriangle`, step 5 of 7: `deltaTriangle_disjoint_comp`

Split from `QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 deltaTriangle_disjoint_comp
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The triangle of a Δ-move misses the other components -/

/-- **A Δ-move's triangle is disjoint from every other component**, by the hypothesis `htri`
of `Move.delta`: the triangle meets the link only in the closing edge of component `m`, which
lies in component `m`, and distinct components are disjoint. -/
theorem deltaTriangle_disjoint_comp (L : PolygonalLink ℝ E) (m : Fin L.k) (c : E)
    (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
      segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0))
    (i : Fin L.k) (hi : i ≠ m) :
    Disjoint (convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c})
      (L.comp i).carrier := by
  rw [Set.disjoint_left]
  intro x hx hxi
  have hxL : x ∈ L.carrier := Set.mem_iUnion.mpr ⟨i, hxi⟩
  have hseg : x ∈ segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) := by
    rw [← htri]; exact ⟨hx, hxL⟩
  have hxm : x ∈ (L.comp m).carrier := by
    apply (L.comp m).edge_subset_carrier (Fin.last _)
    simpa [Polygon.edge, Polygon.next_last] using hseg
  exact Set.disjoint_left.mp (L.disjoint hi.symm) hxm hxi
end QOU.MathlibExt.PL
