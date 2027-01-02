/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.CongrOfCross
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `π_zero`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `π_zero`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- A segment: a circle and an index. -/
abbrev S := Σ i : ι, Fin (n d hfin i)

/-- The parametrisation of a segment. -/
noncomputable def π (σ : S d hfin) (s : ℝ) : X := pt d σ.1 (ang (T d hfin σ.1) σ.2 s)

theorem π_zero (σ : S d hfin) : π d hfin σ 0 = pt d σ.1 (T d hfin σ.1 σ.2) := by
  simp [π, ang_zero]

end Data

end Segs

end MathlibExt.Rado
