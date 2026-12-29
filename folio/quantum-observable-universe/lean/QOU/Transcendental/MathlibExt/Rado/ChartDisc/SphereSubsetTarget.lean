/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.BallSubsetTarget

/-!
# Chart discs on a surface modelled on `ℂ`: `sphere_subset_target`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `sphere_subset_target`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem sphere_subset_target : sphere d.c d.ρ ⊆ d.φ.target :=
  sphere_subset_closedBall.trans d.closedBall_subset_target

end ChartDisc

end MathlibExt.Rado
