import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.HomogGDRight

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `homog_dG`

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

lemma homog_dG (b : ℝ → M) : Homog fun x v => lineL k (gD k R x v) b := fun x r v => by
  beta_reduce
  rw [lineL, lineL, ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine lintegral_congr fun t => ?_
  rw [gD_symm, homog_gD_right, gD_symm]

end defs

end

end MathlibExt.KhesinClosed
