import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGCongrLeft

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_eq`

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

lemma dG_eq (a b : ℝ → M) : dG k R a b = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1,
    gD k R (a s) (deriv (fun t => k (a t)) s) (b t) (deriv (fun t => k (b t)) t) := rfl

end defs

end

end MathlibExt.KhesinClosed
