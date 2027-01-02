/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.CenterMemD

/-!
# Chart discs on a surface modelled on `ℂ`: `E_nonempty`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `E_nonempty`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem E_nonempty : d.E.Nonempty := ⟨_, d.D_subset_E d.center_mem_D⟩

end ChartDisc

end MathlibExt.Rado
