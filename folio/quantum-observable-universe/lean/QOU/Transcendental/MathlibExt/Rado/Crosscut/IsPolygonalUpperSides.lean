/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Crosscut.IsArcBetweenImageHomeomorph

/-!
# The crosscut theorem for an arbitrary arc: `isPolygonal_upperSides`

One step of `QOU.Transcendental.MathlibExt.Rado.Crosscut`.

Archimedean step: T3 `isPolygonal_upperSides`
-/

namespace MathlibExt.Rado

open Set Schoenflies Bornology unitInterval

/-! ### Taming a pair of arcs -/

/-- The upper half of the square boundary is polygonal. -/
theorem isPolygonal_upperSides : IsPolygonal (sideTop ∪ sideLeft) :=
  ⟨[cornerNE, cornerNW, cornerSW], by
    simp only [sideTop, sideLeft, poly_cons_cons, poly_singleton]
    rw [union_eq_self_of_subset_right (singleton_subset_iff.2 (right_mem_segment ℝ _ _))]⟩

end MathlibExt.Rado
