import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.GDLeft

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `gD_right`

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

lemma gD_right {y : M} (hy : y ∉ chartBall k R) (x : M) (v w : R3) : gD k R x v y w = 0 := by
  by_cases hx : x ∈ chartBall k R
  · rw [gD, indicator_of_mem hx, indicator_of_notMem hy]
  · exact gD_left hx _ _ _

end defs

end

end MathlibExt.KhesinClosed
