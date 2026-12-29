/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.DSubsetE

/-!
# Chart discs on a surface modelled on `ℂ`: `γ_subset_E`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `γ_subset_E`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem γ_subset_E : d.γ ⊆ d.E := image_mono sphere_subset_closedBall

end ChartDisc

end MathlibExt.Rado
