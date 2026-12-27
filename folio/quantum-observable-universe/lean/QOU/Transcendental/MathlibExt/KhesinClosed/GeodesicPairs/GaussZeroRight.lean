import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs.GaussZeroLeft

/-!
# The absolute Gauss integral of two shortest geodesics: `gauss_zero_right`

One step towards `absGauss_geodesics`; see `GeodesicPairs.lean`.

Archimedean step: T2 gauss_zero_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma gauss_zero_right (p q v : R3) : gauss p q v 0 = 0 := by
  have := gauss_smul_right p q v 0 0
  rwa [zero_smul, zero_mul] at this

end

end MathlibExt.KhesinClosed
