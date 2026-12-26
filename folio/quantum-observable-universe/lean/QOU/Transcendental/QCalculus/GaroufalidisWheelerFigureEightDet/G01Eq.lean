import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.SummableG
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.NormETau

/-!
# `GaroufalidisWheelerFigureEightDet`, step 13 of 15: `g01_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 g01_eq
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

theorem g01_eq {τ : ℂ} (hτ : 0 < τ.im) (z : ℂ) :
    g01 z τ = (e z)⁻¹ * (gB (e τ) (e z)⁻¹ + gL (e τ) (e z)⁻¹ * gA (e τ) (e z)⁻¹) := by
  have s := summable_g (e_ne_zero τ) (norm_e_tau hτ) (e z)⁻¹
  unfold g01 gA gB gL
  rw [← tsum_mul_left, ← s.2.tsum_add (s.1.mul_left _), ← tsum_mul_left]
  exact tsum_congr fun k => by rw [pow_succ, gCoef]; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
