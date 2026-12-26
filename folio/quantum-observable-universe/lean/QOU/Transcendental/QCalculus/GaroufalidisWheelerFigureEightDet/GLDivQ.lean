import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.ThetaPrimeDivQ

/-!
# `GaroufalidisWheelerFigureEightDet`, step 10 of 15: `gL_div_q`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 gL_div_q
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- `λ(x/q) = λ(x) − 1`. -/
theorem gL_div_q (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {x : ℂ} (hx : x ≠ 0) (hθ : jacobiTheta x q ≠ 0) :
    gL q (q⁻¹ * x) = gL q x - 1 := by
  unfold gL
  rw [thetaPrime_div_q hq0 hq hx, jacobiTheta_div_q hx hq0 hq]
  field_simp; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
