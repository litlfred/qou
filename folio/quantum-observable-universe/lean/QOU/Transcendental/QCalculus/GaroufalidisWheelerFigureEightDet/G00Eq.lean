import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs

/-!
# `GaroufalidisWheelerFigureEightDet`, step 12 of 15: `g00_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 g00_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

theorem g00_eq (z τ : ℂ) : g00 z τ = (e z)⁻¹ * gA (e τ) (e z)⁻¹ := by
  unfold g00 gA gCoef
  rw [← tsum_mul_left]
  exact tsum_congr fun k => by rw [pow_succ]; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
