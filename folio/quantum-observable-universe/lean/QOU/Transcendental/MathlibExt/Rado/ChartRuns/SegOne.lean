/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns.SegZero

/-!
# The runs of a circle through a disc: `seg_one`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `seg_one`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

variable [T2Space X] (m : ι)

omit [T2Space X] in
theorem seg_one (j : ι) (o t : ℕ) : π d hfin (seg d hfin j o t) 1 = vert d hfin j o (t + 1) := by
  rw [π_one]
  simp only [seg, vert]
  rw [pt_T_succ d hfin j _ (Nat.mod_lt _ (by have := six_le d hfin j; omega)), Nat.mod_add_mod,
    ← add_assoc]

end Segs

end MathlibExt.Rado
