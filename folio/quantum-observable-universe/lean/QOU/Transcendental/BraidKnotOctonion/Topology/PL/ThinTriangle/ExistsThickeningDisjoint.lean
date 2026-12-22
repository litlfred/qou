import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

/-!
# `ThinTriangle`, step 1 of 7: `exists_thickening_disjoint`

Split from `QOU.Transcendental.BraidKnotOctonion.Topology.PL.ThinTriangle` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_thickening_disjoint
-/

set_option autoImplicit false

/-!
# Thin triangles miss what their base misses

Two facts used to put a Δ-move, or a link, into general position without changing what the
moved triangle meets.

* **Stability under moving vertices** (`exists_hull_disjoint_of_near`): if a compact convex set
  `S` misses a closed set `K`, there is `ε > 0` such that the convex hull of any set of points,
  each within `ε` of `S`, still misses `K`. Specialisations:
  * `exists_triangle_disjoint_of_near`: a triangle `abc` missing `K` keeps missing it when each
    vertex moves by less than `ε`;
  * `exists_thin_triangle_disjoint`: if `K` misses the segment `[a, b]`, then the triangle
    `abc` misses `K` whenever `dist c a < ε` (a thin triangle over `[a, b]`).
* **A Δ-move's triangle misses the other components** (`deltaTriangle_disjoint_comp`): the
  hypothesis `htri` of `Move.delta` makes the triangle meet the link only in the closing edge
  of the moved component, so it is disjoint from every other component.

All statements are in a real normed space; the proofs use only that a thickening of a convex
set is convex (`Convex.thickening`) and that a compact set and a disjoint closed set have
disjoint thickenings (`Disjoint.exists_thickenings`).
-/

namespace QOU.MathlibExt.PL

open Set Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## Moving the vertices of a convex set -/

omit [NormedSpace ℝ E] in
/-- A compact set disjoint from a closed set has a thickening that is still disjoint from it. -/
lemma exists_thickening_disjoint {S K : Set E} (hS : IsCompact S) (hK : IsClosed K)
    (h : Disjoint S K) : ∃ δ, 0 < δ ∧ Disjoint (thickening δ S) K := by
  obtain ⟨δ, hδ, hd⟩ := h.exists_thickenings hS hK
  exact ⟨δ, hδ, hd.mono_right (self_subset_thickening hδ K)⟩
end QOU.MathlibExt.PL
