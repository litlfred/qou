/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.SubsetOfMeet

/-!
# A chart cell, back on the surface: `cplx_symm_mem_closedBall`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `cplx_symm_mem_closedBall`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

/-- All the circles. -/
def Γ : Set X := ⋃ i, (d i).γ

/-- Back from the plane to the surface through the chart at `m`. -/
noncomputable def g (z : Plane) : X := (d m).φ.symm (cplx.symm z)

theorem cplx_symm_mem_closedBall {z : Plane} (hz : z ∈ closedBall (cplx (d m).c) (d m).ρ) :
    cplx.symm z ∈ closedBall (d m).c (d m).ρ := by
  rw [mem_closedBall] at hz ⊢
  have e := cplx.symm.dist_map z (cplx (d m).c)
  rw [cplx.symm_apply_apply] at e
  rwa [e]

end Segs

end MathlibExt.Rado
