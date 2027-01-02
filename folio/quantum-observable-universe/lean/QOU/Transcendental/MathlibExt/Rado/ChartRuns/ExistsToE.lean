/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns.CplxMemSphere

/-!
# The runs of a circle through a disc: `exists_toE`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `exists_toE`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

variable [T2Space X] (m : ι)

/-- Every segment has an edge of the chart system at `m` that is this segment when it lies in the
closed disc. -/
theorem exists_toE (σ : S d hfin) :
    ∃ e : Em d hfin m, π d hfin σ '' Icc 0 1 ⊆ (d m).E → e.1 = σ := by
  by_cases h : π d hfin σ '' Icc 0 1 ⊆ (d m).E
  · exact ⟨⟨σ, h⟩, fun _ => rfl⟩
  · exact ⟨cE d hfin m ⟨0, by have := six_le d hfin m; omega⟩, fun h' => absurd h' h⟩

end Segs

end MathlibExt.Rado
