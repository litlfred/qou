import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGRevLeft

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_congr_left`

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

lemma dG_congr_left {a a' : ℝ → M} (h : ∀ t ∈ Icc (0 : ℝ) 1, a t = a' t) (b : ℝ → M) :
    dG k R a b = dG k R a' b := lineL_congr h

end defs

end

end MathlibExt.KhesinClosed
