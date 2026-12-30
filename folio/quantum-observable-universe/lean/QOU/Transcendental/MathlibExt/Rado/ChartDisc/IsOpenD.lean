/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.DEq

/-!
# Chart discs on a surface modelled on `ℂ`: `isOpen_D`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `isOpen_D`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem isOpen_D : IsOpen d.D := by
  rw [D_eq]; exact d.φ.isOpen_inter_preimage isOpen_ball

end ChartDisc

end MathlibExt.Rado
