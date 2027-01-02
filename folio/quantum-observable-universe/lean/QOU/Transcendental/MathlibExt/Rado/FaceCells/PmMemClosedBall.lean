/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.GInjOn
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `pm_mem_closedBall`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `pm_mem_closedBall`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

theorem pm_mem_closedBall (e : Em d hfin m) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    pm d hfin m e s ∈ closedBall (cplx (d m).c) (d m).ρ := by
  have := φ_mem_closedBall d (e.2 ⟨s, hs, rfl⟩)
  rw [mem_closedBall] at this ⊢
  simp only [pm]
  rwa [cplx.dist_map]

end Segs

end MathlibExt.Rado
