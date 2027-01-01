import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.GDRight

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `gD_symm`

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

lemma gD_symm (x : M) (v : R3) (y : M) (w : R3) : gD k R x v y w = gD k R y w x v := by
  by_cases hx : x ∈ chartBall k R
  · by_cases hy : y ∈ chartBall k R
    · rw [gD_of_mem hx hy, gD_of_mem hy hx, gauss_symm]
    · rw [gD_right hy, gD_left hy]
  · rw [gD_left hx, gD_right hx]

end defs

end

end MathlibExt.KhesinClosed
