/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.EndsOfCross

/-!
# The segments of a family of chart circles: `π_mem_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `π_mem_γ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem π_mem_γ (σ : S d hfin) (s : ℝ) : π d hfin σ s ∈ (d σ.1).γ := pt_mem_γ d _ _

end Data

end Segs

end MathlibExt.Rado
