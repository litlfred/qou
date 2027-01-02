import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Symbol
import Mathlib.Geometry.Manifold.ChartedSpace
import Mathlib.Geometry.Manifold.HasGroupoid

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `inChart_opens`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 inChart_opens
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- a function on `M`, differentiable in the chart at a point of an open set, restricts to a function
differentiable in the chart of the open set -/
theorem inChart_opens {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] {U : TopologicalSpace.Opens M}
    (F : M → ℂ) (y : U) (h : DifferentiableAt ℂ (inChart (y : M) F) (chartPoint (y : M))) :
    DifferentiableAt ℂ (inChart y fun z : U => F z) (chartPoint y) := by
  change DifferentiableAt ℂ _ (chartPoint (y : M))
  refine h.congr_of_eventuallyEq ?_
  filter_upwards [U.chartAt_subtype_val_symm_eventuallyEq (H := ℂ) (x := y)] with w hw
  simp only [inChart, hw, Function.comp_apply]

end QOU.MassTheory.LiWangRegulatorPeriods
