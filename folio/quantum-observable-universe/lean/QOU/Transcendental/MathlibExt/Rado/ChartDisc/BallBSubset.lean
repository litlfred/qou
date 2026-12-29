/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Circles
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Chart discs on a surface modelled on `ℂ`: `ball_b_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `ball_b_subset`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

/-- A round disc in the chart at `x`, with room up to radius `b` inside the chart's target. -/
structure ChartDisc where
  /-- The point whose chart is used. -/
  x : X
  /-- The centre, in the chart. -/
  c : ℂ
  /-- The radius. -/
  ρ : ℝ
  /-- The room: the closed disc of radius `b` lies in the chart's target. -/
  b : ℝ
  ρ_pos : 0 < ρ
  ρ_lt_b : ρ < b
  closedBall_subset : closedBall c b ⊆ (chartAt ℂ x).target

namespace ChartDisc

variable {X} (d : ChartDisc X)

/-- The chart. -/
noncomputable abbrev φ : OpenPartialHomeomorph X ℂ := chartAt ℂ d.x

/-- The open disc. -/
def D : Set X := d.φ.symm '' ball d.c d.ρ

/-- The closed disc. -/
def E : Set X := d.φ.symm '' closedBall d.c d.ρ

/-- The boundary circle. -/
def γ : Set X := chartCircle d.x d.c d.ρ

theorem ball_b_subset : ball d.c d.b ⊆ d.φ.target := ball_subset_closedBall.trans d.closedBall_subset

end ChartDisc

end MathlibExt.Rado
