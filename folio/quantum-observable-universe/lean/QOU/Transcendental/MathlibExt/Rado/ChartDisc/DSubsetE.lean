/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.IsCompactGamma

/-!
# Chart discs on a surface modelled on `ℂ`: `D_subset_E`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `D_subset_E`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem D_subset_E : d.D ⊆ d.E := image_mono ball_subset_closedBall

end ChartDisc

end MathlibExt.Rado
