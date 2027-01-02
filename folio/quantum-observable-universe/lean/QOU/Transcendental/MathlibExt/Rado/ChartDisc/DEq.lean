/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.SphereSubsetTarget

/-!
# Chart discs on a surface modelled on `ℂ`: `D_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `D_eq`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem D_eq : d.D = d.φ.source ∩ d.φ ⁻¹' ball d.c d.ρ :=
  d.φ.symm_image_eq_source_inter_preimage d.ball_subset_target

end ChartDisc

end MathlibExt.Rado
