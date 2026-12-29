/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ConvexDisc.ConvexClosedSquare

/-!
# `MathlibExt.Rado.ConvexDisc` — closed Jordan regions onto convex bodies, boundary prescribed: `frontier_union_inside_closedSquare`

One step of `QOU.Transcendental.MathlibExt.Rado.ConvexDisc`.

Archimedean step: T3 `frontier_union_inside_closedSquare`
-/

namespace MathlibExt.Rado

open Set Schoenflies Metric

/-- The boundary of the unit square together with its inside is the closed unit square. -/
theorem frontier_union_inside_closedSquare :
    frontier (Plane.closedSquare (0 : Plane) 1) ∪ inside (frontier (Plane.closedSquare 0 1))
      = Plane.closedSquare 0 1 := by
  rw [inside_frontier_closedSquare, Plane.frontier_closedSquare]
  ext x
  simp only [mem_union, mem_setOf_eq, Plane.openSquare, Plane.closedSquare]
  constructor
  · rintro (h | h)
    · exact h.le
    · exact h.le
  · intro h
    rcases h.lt_or_eq with h | h
    · exact Or.inr h
    · exact Or.inl h

end MathlibExt.Rado
