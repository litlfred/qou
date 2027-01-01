import QOU.Transcendental.MathlibExt.HelicityManifold.ChartIntegral
import QOU.Transcendental.MathlibExt.HelicityManifold.HalfSpace

/-!
# Gradients in a box are orthogonal to a curl: `rowForm_apply`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `rowForm_apply`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The functional with the coefficients `c`. -/
def rowForm (c : E3) : E3 →L[ℝ] ℝ := ∑ i, c i • (EuclideanSpace.proj i : E3 →L[ℝ] ℝ)

lemma rowForm_apply (c v : E3) : rowForm c v = ∑ i, c i * v i := by
  simp [rowForm, ContinuousLinearMap.sum_apply]

end

end MathlibExt.HelicityManifold
