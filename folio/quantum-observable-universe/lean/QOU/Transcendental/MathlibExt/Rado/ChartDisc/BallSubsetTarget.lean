/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.ClosedBallSubsetTarget

/-!
# Chart discs on a surface modelled on `ℂ`: `ball_subset_target`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `ball_subset_target`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem ball_subset_target : ball d.c d.ρ ⊆ d.φ.target :=
  ball_subset_closedBall.trans d.closedBall_subset_target

end ChartDisc

end MathlibExt.Rado
