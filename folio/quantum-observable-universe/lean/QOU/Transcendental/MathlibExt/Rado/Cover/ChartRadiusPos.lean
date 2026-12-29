/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cover.ExistsChartRadius

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs: `chartRadius_pos`

One step of `QOU.Transcendental.MathlibExt.Rado.Cover`.

Archimedean step: T3 `chartRadius_pos`
-/

namespace MathlibExt.Rado

open Set Metric

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

/-- The chosen radius at `x`. -/
noncomputable def chartRadius (x : X) : ℝ := (exists_chart_radius x).choose

theorem chartRadius_pos (x : X) : 0 < chartRadius x := (exists_chart_radius x).choose_spec.1

end MathlibExt.Rado
