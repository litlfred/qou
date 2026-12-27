import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.AbsGaussRevLeft

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `inBall_eq`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 inBall_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma inBall_eq (R : ℝ) (a : ℝ → M) : inBall k R a = Icc 0 1 ∩ a ⁻¹' chartBall k R := rfl

end

end

end MathlibExt.KhesinClosed
