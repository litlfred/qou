/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cover.ChartRadiusPos

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs: `closedBall_two_chartRadius_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.Cover`.

Archimedean step: T3 `closedBall_two_chartRadius_subset`
-/

namespace MathlibExt.Rado

open Set Metric

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

theorem closedBall_two_chartRadius_subset (x : X) :
    closedBall (chartAt RPlane x x) (2 * chartRadius x) ⊆ (chartAt RPlane x).target :=
  (exists_chart_radius x).choose_spec.2

end MathlibExt.Rado
