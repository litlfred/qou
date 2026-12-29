/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.ComplGammaSubset

/-!
# The segments seen in one chart: `disjoint_D_compl_E`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `disjoint_D_compl_E`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem disjoint_D_compl_E (m : ι) : Disjoint (d m).D (d m).Eᶜ :=
  disjoint_compl_right.mono_left (d m).D_subset_E

end Segs

end MathlibExt.Rado
