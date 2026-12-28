import QOU.Transcendental.MathlibExt.KhesinClosed.ChartField.CurlECoeff
import MathlibExt.AlternatingThree

/-!
# The volume form and a potential in a chart: `chartVec_sum`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `chartVec_sum`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma chartVec_sum (x₀ : M) (u v : E3) : chartVec (I := I) x₀ u v =
    v 0 • chartVec x₀ u (ee 0) + v 1 • chartVec x₀ u (ee 1) + v 2 • chartVec x₀ u (ee 2) := by
  rw [← chartVec_smul, ← chartVec_smul, ← chartVec_smul, ← chartVec_add, ← chartVec_add]
  have h := eq_sum_ee v
  rw [Fin.sum_univ_three] at h
  rw [← h]

end

end MathlibExt.HelicityManifold
