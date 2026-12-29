import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.ChartDomMem

/-!
# The pull-back of a potential: `chartVec_mfderiv_source`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `chartVec_mfderiv_source`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

lemma chartVec_mfderiv_source {y₀ y : N} (hy : y ∈ (extChartAt J y₀).source) (z : E3) :
    (chartVec (I := J) y₀ (extChartAt J y₀ y)
      (mfderiv J 𝓘(ℝ, E3) (extChartAt J y₀) y z) : E3) = z := by
  have h1 : ∀ z : E3, (chartVec (I := J) y₀ (extChartAt J y₀ y) (mfderiv J 𝓘(ℝ, E3)
      (extChartAt J y₀) ((extChartAt J y₀).symm (extChartAt J y₀ y)) z) : E3) = z := fun z =>
    chartVec_mfderiv ((extChartAt J y₀).map_source hy) z
  rw [(extChartAt J y₀).left_inv hy] at h1
  exact h1 z

end

end MathlibExt.HelicityManifold
