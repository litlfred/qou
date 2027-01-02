/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cover.ClosedBallTwoChartRadiusSubset

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs: `isOpen_chartDisc`

One step of `QOU.Transcendental.MathlibExt.Rado.Cover`.

Archimedean step: T3 `isOpen_chartDisc`
-/

namespace MathlibExt.Rado

open Set Metric

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

/-- The open chart disc at `x`: points of the chart's source whose image is within
`chartRadius x` of the image of `x`. -/
def chartDisc (x : X) : Set X :=
  (chartAt RPlane x).source ∩ chartAt RPlane x ⁻¹' ball (chartAt RPlane x x) (chartRadius x)

theorem isOpen_chartDisc (x : X) : IsOpen (chartDisc x) :=
  (chartAt RPlane x).isOpen_inter_preimage isOpen_ball

end MathlibExt.Rado
