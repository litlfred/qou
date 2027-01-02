/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.PiZero
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `π_one`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `π_one`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem π_one (σ : S d hfin) : π d hfin σ 1 = pt d σ.1 (T d hfin σ.1 (σ.2 + 1)) := by
  simp [π, ang_one]

end Data

end Segs

end MathlibExt.Rado
