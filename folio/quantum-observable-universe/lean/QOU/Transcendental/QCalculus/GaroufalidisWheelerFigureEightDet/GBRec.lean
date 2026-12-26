import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.OneSubPowNe
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.GCoefSucc
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightDet.SummableG

/-!
# `GaroufalidisWheelerFigureEightDet`, step 6 of 15: `gB_rec`

One archimedean step per module; the overview is in `GaroufalidisWheelerFigureEightDet.lean`.

Archimedean step: T2 gB_rec
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerSlash MathlibExt.QPochhammerTheta
open QOU.QCalculus.GaroufalidisWheelerConnection (theta_shift fMinus1_series_eq norm_e_lt)
open QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection (theta_zero)
open QOU.Core.CutLimit (ConvergesTo convergesTo_of_tendstoEps)


variable {q : ℂ}

/-- `B(y) − 2B(qy) + B(q²y) = −qy B(qy) + A(y) − A(q²y)`. -/
theorem gB_rec (hq0 : q ≠ 0) (hq : ‖q‖ < 1) (y : ℂ) :
    gB q y - 2 * gB q (q * y) + gB q (q * (q * y)) =
      -(q * y) * gB q (q * y) + gA q y - gA q (q * (q * y)) := by
  have s := fun x => (summable_g hq0 hq x).2
  have sA := fun x => (summable_g hq0 hq x).1
  have h : ∑' k, harm q k * gCoef q k * (1 - q ^ k) ^ 2 * y ^ k =
      gB q y - 2 * gB q (q * y) + gB q (q * (q * y)) := by
    unfold gB
    rw [← tsum_mul_left, ← (s y).tsum_sub ((s (q * y)).mul_left 2),
      ← ((s y).sub ((s (q * y)).mul_left 2)).tsum_add (s (q * (q * y)))]
    refine tsum_congr fun k => ?_
    simp only [mul_pow]; ring
  have hs : Summable fun k => harm q k * gCoef q k * (1 - q ^ k) ^ 2 * y ^ k := by
    refine (((s y).sub ((s (q * y)).mul_left 2)).add (s (q * (q * y)))).congr fun k => ?_
    simp only [mul_pow]; ring
  have hsA := (sA y).sub (sA (q * (q * y)))
  have hA : gA q y - gA q (q * (q * y)) =
      ∑' k, gCoef q (k + 1) * (1 - q ^ (k + 1)) * (1 + q ^ (k + 1)) * y ^ (k + 1) := by
    unfold gA
    rw [← (sA y).tsum_sub (sA (q * (q * y))), hsA.tsum_eq_zero_add]
    simp only [pow_zero, sub_self, zero_add]
    refine tsum_congr fun k => ?_
    simp only [mul_pow]; ring
  have hsA' : Summable fun k =>
      gCoef q (k + 1) * (1 - q ^ (k + 1)) * (1 + q ^ (k + 1)) * y ^ (k + 1) := by
    refine ((summable_nat_add_iff 1).2 hsA).congr fun k => ?_
    simp only [mul_pow]; ring
  rw [← h, hs.tsum_eq_zero_add, add_sub_assoc, hA, gB, ← tsum_mul_left,
    ← ((s (q * y)).mul_left _).tsum_add hsA']
  simp only [pow_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, mul_zero,
    zero_mul, zero_add]
  refine tsum_congr fun k => ?_
  have h1 := gCoef_succ hq k
  have h2 := one_sub_pow_ne hq k
  have h0 : harm q (k + 1) = harm q k + (1 + q ^ (k + 1)) / (1 - q ^ (k + 1)) := by
    rw [harm, sum_Icc_succ_top (by omega), ← harm]
  rw [h0, mul_pow]
  have h3 : (1 + q ^ (k + 1)) / (1 - q ^ (k + 1)) * (1 - q ^ (k + 1)) = 1 + q ^ (k + 1) :=
    div_mul_cancel₀ _ h2
  linear_combination harm q k * y ^ (k + 1) * h1 +
    gCoef q (k + 1) * (1 - q ^ (k + 1)) * y ^ (k + 1) * h3

end QOU.QCalculus.GaroufalidisWheelerFigureEight
