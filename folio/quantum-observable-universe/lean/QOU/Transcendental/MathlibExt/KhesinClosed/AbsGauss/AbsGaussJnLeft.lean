import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.HomogGaussL

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `absGauss_jn_left`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 absGauss_jn_left
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma absGauss_jn_left (R : ℝ) (a a' e : ℝ → M) :
    absGauss k R (jn a a') e = absGauss k R a e + absGauss k R a' e :=
  lineL_jn (homog_gaussL k e R) a a'

end

end MathlibExt.KhesinClosed
