import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TendstoInChart

/-!
# `LiWangRegulatorPeriods`, step 41 of 51: `inChart_eventuallyEq`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 inChart_eventuallyEq
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric Set
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- Local equality, read in the chart. -/
theorem inChart_eventuallyEq {E : Type*} {y : M} {f g : M → E} (h : f =ᶠ[𝓝 y] g) : inChart y f =ᶠ[𝓝
    (chartPoint y)] inChart y g :=
  (tendsto_inChart y).eventually h

end QOU.MassTheory.LiWangRegulatorPeriods
