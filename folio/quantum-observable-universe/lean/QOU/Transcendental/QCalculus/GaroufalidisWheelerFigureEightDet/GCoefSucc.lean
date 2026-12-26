import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.OneSubPowNe

/-!
# `GaroufalidisWheelerFigureEightDet`, step 2 of 15: `gCoef_succ`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 gCoef_succ
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

theorem gCoef_succ (hq : ‖q‖ < 1) (k : ℕ) :
    gCoef q (k + 1) * (1 - q ^ (k + 1)) ^ 2 = -q ^ (k + 1) * gCoef q k := by
  have h := one_sub_pow_ne hq k
  have e1 : qPochFin q q (k + 1) = qPochFin q q k * (1 - q ^ (k + 1)) := by
    rw [qPochFin, prod_range_succ, ← qPochFin, ← pow_succ']
  have e2 : (k + 1) * (k + 1 + 1) / 2 = k * (k + 1) / 2 + (k + 1) := by
    rw [show (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) by ring,
      Nat.add_mul_div_left _ _ two_pos]
  rw [gCoef, gCoef, e1, e2, mul_pow, ← div_div, div_mul_cancel₀ _ (pow_ne_zero 2 h)]
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
