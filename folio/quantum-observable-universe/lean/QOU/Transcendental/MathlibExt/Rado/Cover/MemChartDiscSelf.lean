/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cover.IsOpenChartDisc

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs: `mem_chartDisc_self`

One step of `QOU.Transcendental.MathlibExt.Rado.Cover`.

Archimedean step: T3 `mem_chartDisc_self`
-/

namespace MathlibExt.Rado

open Set Metric

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

theorem mem_chartDisc_self (x : X) : x ∈ chartDisc x :=
  ⟨mem_chart_source RPlane x, mem_ball_self (chartRadius_pos x)⟩

end MathlibExt.Rado
