import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs
import Mathlib.Geometry.Manifold.IsManifold.ExtChartAt

/-!
# `LiWangRegulatorPeriods`, step 35 of 51: `chartAt_symm_chartPoint`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 chartAt_symm_chartPoint
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex Metric
open scoped Manifold ContDiff

variable {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M]

/-- The inverse chart takes the centre to the point. -/
theorem chartAt_symm_chartPoint (p : M) : (chartAt ℂ p).symm (chartPoint p) = p := (chartAt ℂ p).left_inv
    (mem_chart_source ℂ p)

end QOU.MassTheory.LiWangRegulatorPeriods
