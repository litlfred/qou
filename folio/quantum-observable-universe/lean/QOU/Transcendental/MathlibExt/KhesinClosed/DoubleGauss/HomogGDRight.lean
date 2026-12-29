import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.GDSymm

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `homog_gD_right`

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

lemma homog_gD_right (x : M) (v : R3) : Homog (gD k R x v) := fun y r w => by
  by_cases hx : x ∈ chartBall k R
  · by_cases hy : y ∈ chartBall k R
    · rw [gD_of_mem hx hy, gD_of_mem hx hy, gauss_smul_right, enorm_mul, Real.enorm_eq_ofReal_abs r]
    · rw [gD_right hy, gD_right hy, mul_zero]
  · rw [gD_left hx, gD_left hx, mul_zero]

end defs

end

end MathlibExt.KhesinClosed
