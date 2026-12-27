import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.GaussSmulLeft

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `homog_gauss_right`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 homog_gauss_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

lemma homog_gauss_right (k : OpenPartialHomeomorph M R3) (x : M) (v : R3) :
    Homog fun (y : M) w => ‖gauss (k x) (k y) v w‖ₑ := fun y r w => by
  beta_reduce
  rw [gauss_smul_right, enorm_mul, Real.enorm_eq_ofReal_abs r]

end

end MathlibExt.KhesinClosed
