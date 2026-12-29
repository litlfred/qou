/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# The segments seen in one chart: `pm_eq_iff`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `pm_eq_iff`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

theorem pm_eq_iff {e e' : Em d hfin m} {s s' : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (hs' : s' ∈ Icc (0 : ℝ) 1) : pm d hfin m e s = pm d hfin m e' s' ↔
      π d hfin e.1 s = π d hfin e'.1 s' := by
  unfold pm
  constructor
  · intro h
    exact (d m).φ.injOn (pm_mem_source d hfin m e hs) (pm_mem_source d hfin m e' hs')
      (cplx.injective h)
  · intro h; rw [h]

end System

end Segs

end MathlibExt.Rado
