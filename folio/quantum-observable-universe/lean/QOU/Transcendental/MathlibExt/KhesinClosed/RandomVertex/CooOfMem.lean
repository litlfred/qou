import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean
import QOU.Transcendental.MathlibExt.KhesinClosed.Cones

/-!
# Random points of a chart: `coo_of_mem`

One step towards `mean_kap_edge`; see `RandomVertex.lean`.

Archimedean step: T1 a homothety scales volumes
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The coordinates of a point in the ball of radius `ρ` of the chart, and `0` off the ball. -/
def coo {M : Type*} [TopologicalSpace M] (k : OpenPartialHomeomorph M R3) (ρ : ℝ) (x : M) : R3 :=
  (chartCBall k ρ).indicator k x

section

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {ρ : ℝ}

lemma coo_of_mem {x : M} (h : x ∈ chartCBall k ρ) : coo k ρ x = k x := indicator_of_mem h _

end

end

end MathlibExt.KhesinClosed
