/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.DisjointCellOpenGammaMap
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `isOpen_cellOpen`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `isOpen_cellOpen`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hC hin in
theorem isOpen_cellOpen : IsOpen (cellOpen d hfin m C) := by
  have h1 : IsOpen (cplx.symm '' inside (Chain.pset (pm d hfin m) C)) :=
    cplx.symm.toHomeomorph.isOpenMap _ (sep d hfin m hC).isOpen_inside
  have h2 : cplx.symm '' inside (Chain.pset (pm d hfin m) C) ⊆ (d m).φ.target := by
    rintro _ ⟨z, hz, rfl⟩
    exact (d m).closedBall_subset_target (cplx_symm_mem_closedBall d m
      (ball_subset_closedBall (hin hz).1))
  have := (d m).φ.isOpen_image_symm_of_subset_target h1 h2
  rwa [image_image] at this

end Segs

end MathlibExt.Rado
