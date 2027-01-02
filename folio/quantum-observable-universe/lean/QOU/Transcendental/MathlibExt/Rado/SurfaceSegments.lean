/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.Nomulti
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (surface segments).

Take finitely many chart discs whose boundary circles meet pairwise in finitely many points. On
each circle mark the turns where it meets another circle, plus three more, and the midpoints of
the gaps between them. Cutting each circle at its marks gives a finite family of segments: each is
an arc, two segments meet only at ends, and no two segments join the same two points.

No axiom, no `sorry`.

The earlier results, one per module, are in `SurfaceSegments/`.

Archimedean step: T3 `γ_eq`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- The segments of circle `i` cover it. -/
theorem γ_eq (i : ι) : (d i).γ = ⋃ k : Fin (n d hfin i), π d hfin ⟨i, k⟩ '' Icc 0 1 := by
  apply Subset.antisymm
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨k, hk, s, hs, hks⟩ := exists_seg (T_lt d hfin i) (T_n d hfin i) (d i).ρ_pos
      (by linarith [six_le d hfin i]) hz
    exact mem_iUnion.2 ⟨⟨k, hk⟩, s, hs, by simp [π, pt, hks]⟩
  · simp only [iUnion_subset_iff]
    rintro k _ ⟨s, -, rfl⟩
    exact π_mem_γ d hfin ⟨i, k⟩ s

end Data

end Segs

end MathlibExt.Rado
