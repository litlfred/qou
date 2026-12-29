/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.BallBSubset

/-!
# Chart discs on a surface modelled on `ℂ`: `closedBall_subset_target`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `closedBall_subset_target`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem closedBall_subset_target : closedBall d.c d.ρ ⊆ d.φ.target :=
  (closedBall_subset_closedBall d.ρ_lt_b.le).trans d.closedBall_subset

end ChartDisc

end MathlibExt.Rado
