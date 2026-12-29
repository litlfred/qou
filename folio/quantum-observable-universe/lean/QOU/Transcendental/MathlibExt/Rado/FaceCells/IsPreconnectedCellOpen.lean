/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.IsOpenCellOpen

/-!
# A chart cell, back on the surface: `isPreconnected_cellOpen`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `isPreconnected_cellOpen`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hC hin in
theorem isPreconnected_cellOpen : IsPreconnected (cellOpen d hfin m C) :=
  (sep d hfin m hC).isConnected_inside.isPreconnected.image _
    ((g_continuousOn d m).mono fun z hz => ball_subset_closedBall (hin hz).1)

end Segs

end MathlibExt.Rado
