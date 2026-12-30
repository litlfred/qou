/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TMarks
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `congr_of_cross`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `congr_of_cross`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- A turn of circle `i` lying on another circle is congruent to an even mark. -/
theorem congr_of_cross (i : ι) {v : ℝ} {j : ι} (hj : j ≠ i) (hv : pt d i v ∈ (d j).γ) :
    ∃ a ≤ n d hfin i, a % 2 = 0 ∧ ∃ m : ℤ, v = T d hfin i a + m := by
  obtain ⟨u, hu, he⟩ := exists_pt d i (pt_mem_γ d i v)
  obtain ⟨a, ha, ha2, hTa⟩ := T_marks d hfin i u (Or.inl ⟨hu, j, hj, he ▸ hv⟩)
  obtain ⟨m, hm⟩ := (pt_eq_iff d i).1 he.symm
  exact ⟨a, ha, ha2, m, hTa ▸ hm⟩

end Data

end Segs

end MathlibExt.Rado
