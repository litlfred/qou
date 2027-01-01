import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPairs.EnormGaussSmul

/-!
# The absolute Gauss integral of two shortest geodesics: `gauss_zero_left`

One step towards `absGauss_geodesics`; see `GeodesicPairs.lean`.

Archimedean step: T2 gauss_zero_left
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma gauss_zero_left (p q w : R3) : gauss p q 0 w = 0 := by
  have := gauss_smul_left p q 0 w 0
  rwa [zero_smul, zero_mul] at this

end

end MathlibExt.KhesinClosed
