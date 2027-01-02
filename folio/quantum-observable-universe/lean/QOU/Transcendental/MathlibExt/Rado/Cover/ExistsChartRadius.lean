/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs: `exists_chart_radius`

One step of `QOU.Transcendental.MathlibExt.Rado.Cover`.

Archimedean step: T3 `exists_chart_radius`
-/

namespace MathlibExt.Rado

open Set Metric

/-- The model plane `ℝ²`. -/
abbrev RPlane := EuclideanSpace ℝ (Fin 2)

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

/-- Every point has a chart disc of some radius `r > 0` whose closed double lies in the chart's
target. -/
theorem exists_chart_radius (x : X) :
    ∃ r : ℝ, 0 < r ∧ closedBall (chartAt RPlane x x) (2 * r) ⊆ (chartAt RPlane x).target := by
  obtain ⟨ε, hε, hball⟩ :=
    Metric.isOpen_iff.1 (chartAt RPlane x).open_target _ (mem_chart_target RPlane x)
  refine ⟨ε / 3, by positivity, (closedBall_subset_ball ?_).trans hball⟩
  linarith

end MathlibExt.Rado
