/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Generic
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# Chart circles on a Riemann surface meet finitely often, for generic radii: `continuous_circ`

One step of `QOU.Transcendental.MathlibExt.Rado.Circles`.

Archimedean step: T3 `continuous_circ`
-/

namespace MathlibExt.Rado

open Set Filter Topology Complex Manifold

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The chart circle of radius `ρ` about `c` in the chart at `x`. -/
def chartCircle (x : X) (c : ℂ) (ρ : ℝ) : Set X := (chartAt ℂ x).symm '' Metric.sphere c ρ

/-- The standard parametrisation of the circle of radius `ρ` about `c`. -/
noncomputable def circ (c : ℂ) (ρ : ℝ) (θ : ℝ) : ℂ := c + ρ * exp (θ * I)

theorem continuous_circ (c : ℂ) (ρ : ℝ) : Continuous (circ c ρ) := by
  unfold circ; fun_prop

end MathlibExt.Rado
