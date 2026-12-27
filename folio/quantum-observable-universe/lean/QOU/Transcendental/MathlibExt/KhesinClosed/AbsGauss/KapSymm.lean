import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.KapOfMem

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `kap_symm`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 kap_symm
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma kap_symm (R : ℝ) (x y : M) : kap k R x y = kap k R y x := by
  rw [kap, kap, ker_sub_comm, mul_comm (indicator _ _ x)]

end

end MathlibExt.KhesinClosed
