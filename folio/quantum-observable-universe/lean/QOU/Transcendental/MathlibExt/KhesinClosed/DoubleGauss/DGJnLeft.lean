import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.HomogDG

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_jn_left`

One step towards `dG_geodesics`; see `DoubleGauss.lean`.

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section defs

variable {M : Type*} [TopologicalSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

lemma dG_jn_left (a a' b : ℝ → M) : dG k R (jn a a') b = dG k R a b + dG k R a' b :=
  lineL_jn (homog_dG b) a a'

end defs

end

end MathlibExt.KhesinClosed
