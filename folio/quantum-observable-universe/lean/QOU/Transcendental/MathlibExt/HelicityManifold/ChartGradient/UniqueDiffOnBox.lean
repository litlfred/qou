import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient.RowFormEe

/-!
# Gradients in a box are orthogonal to a curl: `uniqueDiffOn_box`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `uniqueDiffOn_box`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma uniqueDiffOn_box {O : Set E3} (hO : IsOpen O) : UniqueDiffOn ℝ (O ∩ range I) := by
  rw [inter_comm]
  exact I.uniqueDiffOn.inter hO

end

end MathlibExt.HelicityManifold
