/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.IsClosedE

/-!
# Chart discs on a surface modelled on `ℂ`: `isCompact_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `isCompact_γ`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem isCompact_γ : IsCompact d.γ :=
  (isCompact_sphere _ _).image_of_continuousOn
    (d.φ.continuousOn_symm.mono d.sphere_subset_target)

end ChartDisc

end MathlibExt.Rado
