/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.FaceCells.GPm
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# A chart cell, back on the surface: `g_orient`

One step of `QOU.Transcendental.MathlibExt.Rado.FaceCells`.

Archimedean step: T3 `g_orient`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies Bornology

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)
  (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι] (m : ι)

theorem g_orient (dd : Em d hfin m × Bool) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    g d m (orient (pm d hfin m) dd s) = orient (π d hfin) (dd.1.1, dd.2) s := by
  have hs' : 1 - s ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hs.2], by linarith [hs.1]⟩
  unfold orient
  split_ifs
  · exact g_pm d hfin m dd.1 hs
  · exact g_pm d hfin m dd.1 hs'

end Segs

end MathlibExt.Rado
