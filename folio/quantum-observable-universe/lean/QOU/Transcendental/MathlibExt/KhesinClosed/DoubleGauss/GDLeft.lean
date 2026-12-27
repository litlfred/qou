import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.GDOfMem

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `gD_left`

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

lemma gD_left {x : M} (hx : x ∉ chartBall k R) (v : R3) (y : M) (w : R3) : gD k R x v y w = 0 :=
  indicator_of_notMem hx _

end defs

end

end MathlibExt.KhesinClosed
