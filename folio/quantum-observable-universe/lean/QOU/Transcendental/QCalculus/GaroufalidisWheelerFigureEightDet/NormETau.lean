import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs

/-!
# `GaroufalidisWheelerFigureEightDet`, step 11 of 15: `norm_e_tau`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 norm_e_tau
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

theorem norm_e_tau {τ : ℂ} (hτ : 0 < τ.im) : ‖e τ‖ < 1 := by
  have h := norm_e_lt (τ := 4 * τ) (by simpa using hτ)
  rwa [mul_div_cancel_left₀ _ (by norm_num : (4 : ℂ) ≠ 0)] at h

end QOU.QCalculus.GaroufalidisWheelerFigureEight
