/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.PsetSubsetClosedBall
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `g_pset_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `g_pset_subset`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

theorem g_pset_subset (C : List (Em d hfin m × Bool)) :
    g d m '' Chain.pset (pm d hfin m) C ⊆ Γ d := by
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨dd, -, s, hs, rfl⟩ := Chain.mem_pset.1 hz
  rw [g_pm d hfin m dd.1 hs]
  exact mem_iUnion.2 ⟨_, π_mem_γ d hfin _ s⟩

end Segs

end MathlibExt.Rado
