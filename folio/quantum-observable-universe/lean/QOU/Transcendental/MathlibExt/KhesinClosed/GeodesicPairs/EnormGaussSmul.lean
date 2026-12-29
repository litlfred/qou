import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicSwing

/-!
# The absolute Gauss integral of two shortest geodesics: `enorm_gauss_smul`

One step towards `absGauss_geodesics`; see `GeodesicPairs.lean`.

Archimedean step: T2 enorm_gauss_smul
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma enorm_gauss_smul {L L' : ℝ} (hL : 0 ≤ L) (hL' : 0 ≤ L') (p q v w : R3) :
    ‖gauss p q (L • v) (L' • w)‖ₑ = ENNReal.ofReal L * (ENNReal.ofReal L' * ‖gauss p q v w‖ₑ) := by
  rw [gauss_smul_left, gauss_smul_right, enorm_mul, enorm_mul, Real.enorm_of_nonneg hL,
    Real.enorm_of_nonneg hL']

end

end MathlibExt.KhesinClosed
