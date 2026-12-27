import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.LineLCongr

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `lineL_mono`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 lineL_mono
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma lineL_mono {F' : M → R3 → ℝ≥0∞} (h : ∀ x v, F x v ≤ F' x v) (c : ℝ → M) :
    lineL k F c ≤ lineL k F' c := lintegral_mono fun _ => h _ _

end

end MathlibExt.KhesinClosed
