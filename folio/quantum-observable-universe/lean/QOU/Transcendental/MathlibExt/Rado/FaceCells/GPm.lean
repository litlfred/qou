/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.PmMemClosedBall
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `g_pm`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `g_pm`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

theorem g_pm (e : Em d hfin m) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    g d m (pm d hfin m e s) = π d hfin e.1 s := by
  simp only [g, pm, LinearIsometryEquiv.symm_apply_apply]
  exact (d m).φ.left_inv (pm_mem_source d hfin m e hs)

end Segs

end MathlibExt.Rado
