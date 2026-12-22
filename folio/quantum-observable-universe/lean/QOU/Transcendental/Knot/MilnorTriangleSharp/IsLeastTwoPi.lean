/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.Knot.MilnorTriangleSharp

/-!
# `MilnorTriangleSharp`, step 2 of 2: `isLeast_two_pi`

Over closed polygons with nonzero edges, `2π` is the least total curvature: Fenchel's bound
(`two_pi_le_cycCurv`) plus the triangle (`cycCurv_triangle`).

Archimedean step: T3 isLeast_two_pi
-/

set_option autoImplicit false

namespace QOU.Transcendental.Knot.MilnorTriangleSharp

open Real InnerProductGeometry QOU.Transcendental.Knot.FenchelPolygon

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- **The Fenchel bound is the infimum over closed polygons.** `2π` is the least total curvature
of a closed polygon with nonzero edges, and a triangle attains it. -/
theorem isLeast_two_pi [Nontrivial V] :
    IsLeast {K : ℝ | ∃ l : List V, l ≠ [] ∧ (∀ v ∈ l, v ≠ 0) ∧ l.sum = 0 ∧ cycCurv l = K}
      (2 * π) := by
  obtain ⟨a, ha⟩ := exists_ne (0 : V)
  refine ⟨⟨[a, a, -(a + a)], by simp, ?_, by simp, cycCurv_triangle a ha⟩, ?_⟩
  · intro v hv
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hv
    rcases hv with rfl | rfl | rfl
    · exact ha
    · exact ha
    · rw [neg_ne_zero, ← two_smul ℝ]; exact smul_ne_zero two_ne_zero ha
  · rintro K ⟨l, hl, hnz, hs, rfl⟩
    exact two_pi_le_cycCurv _ l rfl hl hnz hs

end QOU.Transcendental.Knot.MilnorTriangleSharp
