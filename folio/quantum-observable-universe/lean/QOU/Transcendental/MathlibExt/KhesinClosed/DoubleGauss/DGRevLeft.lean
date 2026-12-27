import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGJnLeft

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_rev_left`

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

lemma dG_rev_left (a b : ℝ → M) : dG k R (rev 1 a) b = dG k R a b := lineL_rev (homog_dG b) a

end defs

end

end MathlibExt.KhesinClosed
