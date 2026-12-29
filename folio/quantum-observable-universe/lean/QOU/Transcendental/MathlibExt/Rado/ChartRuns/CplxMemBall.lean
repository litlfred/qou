/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns.MemDOf

/-!
# The runs of a circle through a disc: `cplx_mem_ball`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `cplx_mem_ball`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem cplx_mem_ball {m : ι} {x : X} (hx : x ∈ (d m).D) :
    cplx ((d m).φ x) ∈ ball (cplx (d m).c) (d m).ρ := by
  have := φ_mem_ball d hx
  rw [mem_ball] at this ⊢
  rwa [cplx.dist_map]

end Segs

end MathlibExt.Rado
