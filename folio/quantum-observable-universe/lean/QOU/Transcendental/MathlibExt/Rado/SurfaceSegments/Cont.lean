/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.PiOne

/-!
# The segments of a family of chart circles: `cont`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `cont`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem cont (σ : S d hfin) : ContinuousOn (π d hfin σ) (Icc 0 1) :=
  ((continuous_pt d σ.1).comp (continuous_ang _)).continuousOn

end Data

end Segs

end MathlibExt.Rado
