/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.CplxSymmMemClosedBall

/-!
# A chart cell, back on the surface: `g_continuousOn`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `g_continuousOn`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

theorem g_continuousOn : ContinuousOn (g d m) (closedBall (cplx (d m).c) (d m).ρ) :=
  (d m).φ.continuousOn_symm.comp cplx.symm.continuous.continuousOn fun _ hz =>
    (d m).closedBall_subset_target (cplx_symm_mem_closedBall d m hz)

end Segs

end MathlibExt.Rado
