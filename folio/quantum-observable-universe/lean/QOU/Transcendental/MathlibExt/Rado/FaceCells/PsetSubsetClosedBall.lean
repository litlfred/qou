/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.GOrient
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `pset_subset_closedBall`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `pset_subset_closedBall`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

theorem pset_subset_closedBall (C : List (Em d hfin m × Bool)) :
    Chain.pset (pm d hfin m) C ⊆ closedBall (cplx (d m).c) (d m).ρ := by
  intro z hz
  obtain ⟨dd, -, s, hs, rfl⟩ := Chain.mem_pset.1 hz
  exact pm_mem_closedBall d hfin m dd.1 hs

end Segs

end MathlibExt.Rado
