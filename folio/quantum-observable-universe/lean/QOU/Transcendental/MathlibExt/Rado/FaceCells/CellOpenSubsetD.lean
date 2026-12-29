/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.Sep

/-!
# A chart cell, back on the surface: `cellOpen_subset_D`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `cellOpen_subset_D`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

variable [T2Space X] {C : List (Em d hfin m × Bool)} (hC : Chain.IsCycle (pm d hfin m) C)
  (hin : inside (Chain.pset (pm d hfin m) C) ⊆ ball (cplx (d m).c) (d m).ρ \ inPts d hfin m)

include hin in
theorem cellOpen_subset_D : cellOpen d hfin m C ⊆ (d m).D := by
  rintro _ ⟨z, hz, rfl⟩
  have hz' := (hin hz).1
  refine ⟨cplx.symm z, ?_, rfl⟩
  rw [mem_ball] at hz' ⊢
  have e := cplx.symm.dist_map z (cplx (d m).c)
  rw [cplx.symm_apply_apply] at e
  rwa [e]

end Segs

end MathlibExt.Rado
