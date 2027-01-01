import QOU.Transcendental.MathlibExt.HelicityManifold.ConvexPrimitive
import QOU.Transcendental.MathlibExt.HelicityManifold.Independence
import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback
import QOU.Transcendental.MathlibExt.LocalSystemSection

/-!
# Closed one-forms on a simply connected manifold are exact: `isOpen_chartBall`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `isOpen_chartBall`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The set of points of the chart at `x₀` with coordinates in the ball of radius `r`. -/
def chartBall (I : ModelWithCorners ℝ E3 H) (x₀ : M) (r : ℝ) : Set M :=
  (extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' Metric.ball (extChartAt I x₀ x₀) r

lemma isOpen_chartBall (x₀ : M) (r : ℝ) : IsOpen (chartBall I x₀ r) :=
  (continuousOn_extChartAt x₀).isOpen_inter_preimage (isOpen_extChartAt_source x₀)
    Metric.isOpen_ball

end

end MathlibExt.HelicityManifold
