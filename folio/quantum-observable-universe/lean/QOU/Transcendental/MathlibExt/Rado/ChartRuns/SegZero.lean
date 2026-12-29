/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns.ToEVal

/-!
# The runs of a circle through a disc: `seg_zero`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `seg_zero`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

variable [T2Space X] (m : ι)

/-- The segment of circle `j` at position `t` past `o`. -/
noncomputable def seg (j : ι) (o t : ℕ) : S d hfin :=
  ⟨j, ⟨(o + t) % n d hfin j, Nat.mod_lt _ (by have := six_le d hfin j; omega)⟩⟩

/-- The vertex of circle `j` at position `t` past `o`. -/
noncomputable def vert (j : ι) (o t : ℕ) : X := pt d j (T d hfin j ((o + t) % n d hfin j))

omit [T2Space X] in
theorem seg_zero (j : ι) (o t : ℕ) : π d hfin (seg d hfin j o t) 0 = vert d hfin j o t := by
  rw [π_zero]; rfl

end Segs

end MathlibExt.Rado
