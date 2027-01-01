/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.GammaSubsetE

/-!
# Chart discs on a surface modelled on `ℂ`: `E_eq_D_union_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `E_eq_D_union_γ`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem E_eq_D_union_γ : d.E = d.D ∪ d.γ := by
  rw [E, D, γ, chartCircle, ← image_union, ← ball_union_sphere]

end ChartDisc

end MathlibExt.Rado
