import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GCoefSucc
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.SummableG

/-!
# `GaroufalidisWheelerFigureEightDet`, step 5 of 15: `gA_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 gA_rec
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- `A(y) − 2A(qy) + A(q²y) = −qy A(qy)`. -/
theorem gA_rec (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (y : ℂ) :
    gA q y - 2 * gA q (q * y) + gA q (q * (q * y)) = -(q * y) * gA q (q * y) := by
  have s := fun x => (summable_g hq0 hq x).1
  have h : ∑' k, gCoef q k * (1 - q ^ k) ^ 2 * y ^ k =
      gA q y - 2 * gA q (q * y) + gA q (q * (q * y)) := by
    unfold gA
    rw [← tsum_mul_left, ← (s y).tsum_sub ((s (q * y)).mul_left 2),
      ← ((s y).sub ((s (q * y)).mul_left 2)).tsum_add (s (q * (q * y)))]
    refine tsum_congr fun k => ?_
    simp only [mul_pow]; ring
  have hs : Summable fun k => gCoef q k * (1 - q ^ k) ^ 2 * y ^ k := by
    refine (((s y).sub ((s (q * y)).mul_left 2)).add (s (q * (q * y)))).congr fun k => ?_
    simp only [mul_pow]; ring
  rw [← h, hs.tsum_eq_zero_add, gA, ← tsum_mul_left]
  simp only [pow_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero,
    zero_mul, zero_add]
  refine tsum_congr fun k => ?_
  rw [gCoef_succ hq, mul_pow]; ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
