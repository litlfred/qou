/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.InsideUnionSubset
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the faces).

Carry a cell of the disc `m` back to the surface through the chart. Its open part is open and
connected, misses every circle, and its closure adds only points of the circles. So two such open
cells, from any two discs, either coincide or are disjoint.

No axiom, no `sorry`.

The earlier results, one per module, are in `FaceCells/`.

Archimedean step: T3 `closure_cellOpen`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hC hin in
theorem closure_cellOpen : closure (cellOpen d hfin m C) ⊆ cellOpen d hfin m C ∪ Γ d := by
  have hK : IsCompact (closure (inside (Chain.pset (pm d hfin m) C))) :=
    (sep d hfin m hC).isBounded_inside.isCompact_closure
  have hKsub := (closure_inside_subset d hfin m hC hin).trans (inside_union_subset d hfin m hC hin)
  have hgK : IsCompact (g d m '' closure (inside (Chain.pset (pm d hfin m) C))) :=
    hK.image_of_continuousOn ((g_continuousOn d m).mono hKsub)
  refine (closure_minimal (image_mono subset_closure) hgK.isClosed).trans ?_
  refine (image_mono (closure_inside_subset d hfin m hC hin)).trans ?_
  rw [image_union]
  exact union_subset_union le_rfl (g_pset_subset d hfin m C)

end Segs

end MathlibExt.Rado
