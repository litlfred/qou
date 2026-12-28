import BraidKnotOctonion.ButruilleActionCharts
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import MathlibExt.SmoothnessOrder
import QOU.Transcendental.MathlibExt.ThreeSymmetricAction
import MathlibExt.ThreeSymmetricIdentification

/-!
# Step 1 of 31: `hasMFDerivAt_chartAt`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.hasMFDerivAt_chartAt`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {N : Type*} [TopologicalSpace N]
  [ChartedSpace E N]

/-- The differential of the preferred chart at `x` is the identity at `x`. -/
theorem hasMFDerivAt_chartAt (x : N) :
    HasMFDerivAt 𝓘(ℝ, E) 𝓘(ℝ, E) (chartAt E x) x (ContinuousLinearMap.id ℝ E) := by
  refine ⟨(chartAt E x).continuousAt (mem_chart_source E x), ?_⟩
  refine (hasFDerivWithinAt_id _ _).congr_of_eventuallyEq ?_ ?_
  · refine mem_nhdsWithin_of_mem_nhds (Filter.mem_of_superset
      ((chartAt E x).open_target.mem_nhds (mem_chart_target E x)) fun u hu => ?_)
    simp [writtenInExtChartAt, (chartAt E x).right_inv hu]
  · simp [writtenInExtChartAt]

end QOU.Eightfold.ButruilleNK
