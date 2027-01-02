/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns.CplxMemBall

/-!
# The runs of a circle through a disc: `cplx_mem_sphere`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `cplx_mem_sphere`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem cplx_mem_sphere {m : ι} {x : X} (hx : x ∈ (d m).γ) :
    cplx ((d m).φ x) ∈ sphere (cplx (d m).c) (d m).ρ := by
  have := φ_mem_sphere d hx
  rw [mem_sphere] at this ⊢
  rwa [cplx.dist_map]

end Segs

end MathlibExt.Rado
