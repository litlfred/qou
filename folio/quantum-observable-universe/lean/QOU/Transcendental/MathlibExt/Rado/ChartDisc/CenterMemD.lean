/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.DisjointDGamma

/-!
# Chart discs on a surface modelled on `ℂ`: `center_mem_D`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `center_mem_D`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem center_mem_D : d.φ.symm d.c ∈ d.D := ⟨d.c, mem_ball_self d.ρ_pos, rfl⟩

end ChartDisc

end MathlibExt.Rado
