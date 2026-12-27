import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.GaussSmulRight

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `gauss_smul_left`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 gauss_smul_left
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma gauss_smul_left (x y u v : R3) (r : ℝ) : gauss x y (r • u) v = r * gauss x y u v := by
  simp only [gauss, map_smul, LinearMap.smul_apply, dotProduct_smul, smul_eq_mul]

end

end MathlibExt.KhesinClosed
