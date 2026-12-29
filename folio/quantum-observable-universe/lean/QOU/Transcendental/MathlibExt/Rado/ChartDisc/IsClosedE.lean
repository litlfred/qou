/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.IsCompactE

/-!
# Chart discs on a surface modelled on `ℂ`: `isClosed_E`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `isClosed_E`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem isClosed_E [T2Space X] : IsClosed d.E := d.isCompact_E.isClosed

end ChartDisc

end MathlibExt.Rado
