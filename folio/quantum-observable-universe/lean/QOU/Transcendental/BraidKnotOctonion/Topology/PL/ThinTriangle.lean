/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLPolygonalLink
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Topology.MetricSpace.Thickening

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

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

/-- **A triangle keeps missing a closed set when its vertices move a little.** -/
theorem exists_triangle_disjoint_of_near {a b c : E} {K : Set E} (hK : IsClosed K)
    (h : Disjoint (convexHull ℝ {a, b, c}) K) :
    ∃ ε, 0 < ε ∧ ∀ a' b' c' : E, dist a' a < ε → dist b' b < ε → dist c' c < ε →
      Disjoint (convexHull ℝ {a', b', c'}) K := by
  have hfin : ({a, b, c} : Set E).Finite := by simp
  obtain ⟨ε, hε, hP⟩ := exists_hull_disjoint_of_near (Set.Finite.isCompact_convexHull (𝕜 := ℝ) hfin)
    (convex_convexHull ℝ _) hK h
  refine ⟨ε, hε, fun a' b' c' ha hb hc => hP _ ?_⟩
  intro p hp
  rcases hp with rfl | rfl | rfl
  · exact ⟨a, subset_convexHull ℝ _ (by simp), ha⟩
  · exact ⟨b, subset_convexHull ℝ _ (by simp), hb⟩
  · exact ⟨c, subset_convexHull ℝ _ (by simp), hc⟩

/-- **Thin triangles.** If a closed `K` misses the segment `[a, b]`, then for some `ε > 0` the
triangle `abc` misses `K` whenever `dist c a < ε`. -/
theorem exists_thin_triangle_disjoint {a b : E} {K : Set E} (hK : IsClosed K)
    (h : Disjoint (segment ℝ a b) K) :
    ∃ ε, 0 < ε ∧ ∀ c : E, dist c a < ε → Disjoint (convexHull ℝ {a, b, c}) K := by
  obtain ⟨ε, hε, hP⟩ := exists_hull_disjoint_of_near (by rw [← convexHull_pair]; exact Set.Finite.isCompact_convexHull (𝕜 := ℝ) (Set.toFinite _))
    (convex_segment a b) hK h
  refine ⟨ε, hε, fun c hc => hP _ ?_⟩
  intro p hp
  rcases hp with rfl | rfl | rfl
  · exact ⟨p, left_mem_segment ℝ _ _, by simpa using hε⟩
  · exact ⟨p, right_mem_segment ℝ _ _, by simpa using hε⟩
  · exact ⟨a, left_mem_segment ℝ _ _, hc⟩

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

/-- The same, phrased for a `Move.delta`: the triangle of the move misses every component of
the moved link other than the moved one. -/
theorem Move.delta_triangle_disjoint {L L' : PolygonalLink ℝ E} (e : Fin L.k ≃ Fin L'.k)
    (m : Fin L.k) (c : E)
    (hother : ∀ i, i ≠ m → L'.comp (e i) = L.comp i)
    (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
      segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0))
    (i : Fin L.k) (hi : i ≠ m) :
    Disjoint (convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c})
      (L'.comp (e i)).carrier := by
  rw [hother i hi]
  exact deltaTriangle_disjoint_comp L m c htri i hi

end QOU.MathlibExt.PL
