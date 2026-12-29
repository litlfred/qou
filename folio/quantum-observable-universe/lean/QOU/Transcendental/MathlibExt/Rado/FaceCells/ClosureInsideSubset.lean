/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.IsPreconnectedCellOpen
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `closure_inside_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `closure_inside_subset`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hC hin in
theorem closure_inside_subset :
    closure (inside (Chain.pset (pm d hfin m) C)) ⊆
      inside (Chain.pset (pm d hfin m) C) ∪ Chain.pset (pm d hfin m) C := by
  rw [closure_eq_self_union_frontier, (sep d hfin m hC).frontier_inside]

end Segs

end MathlibExt.Rado
