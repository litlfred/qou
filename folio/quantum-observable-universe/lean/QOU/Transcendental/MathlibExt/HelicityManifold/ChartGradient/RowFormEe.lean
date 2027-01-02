import QOU.Transcendental.MathlibExt.HelicityManifold.ChartGradient.RowFormApply

/-!
# Gradients in a box are orthogonal to a curl: `rowForm_ee`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `rowForm_ee`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma rowForm_ee (c : E3) (i : Fin 3) : rowForm c (ee i) = c i := by
  rw [rowForm_apply, Fin.sum_univ_three]
  fin_cases i <;> simp [ee]

end

end MathlibExt.HelicityManifold
