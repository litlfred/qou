import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TendstoWindow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TendstoOfParity
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.GaussPsi

/-!
# `GaroufalidisWheelerConnection`, step 56 of 111: `durfeeSum_tendsto`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 durfeeSum_tendsto
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerConnection

open Filter Topology Finset
open QOU.QCalculus.GaroufalidisWheelerFigureEight MathlibExt.QEulerSeries
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_half e_int e_ne_zero e_one)
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_mul_q
  jacobiTheta_one)
open QOU.Core.QGammaTower (qPoch)
open QOU.Core.QPochhammerConvolution

variable {r : ℂ}

/-- The limit of `durfeeSum` as `n → ∞`. -/
theorem durfeeSum_tendsto (hr0 : r ≠ 0) (hr : ‖r‖ < 1) :
    Tendsto (fun n : ℕ => pochInf (r ^ 2) (r ^ 2) * durfeeSum r n) atTop (𝓝 1) := by
  have hq := norm_pow_four_lt hr
  have hg := gauss_psi hr0 hr
  have hne := pochInf_ne_zero hq hq
  have h1 : pochInf (r ^ 2) (r ^ 2) * ((∑' i : ℤ, r ^ (4 * i ^ 2 + 2 * i)) *
      ((pochInf (r ^ 4) (r ^ 4))⁻¹) ^ 2) = 1 := by
    rw [← mul_assoc, mul_comm (pochInf _ _), hg, ← mul_pow, mul_inv_cancel₀ hne, one_pow]
  have s1 : Summable fun i : ℤ => ‖r ^ (4 * i ^ 2 + 2 * i)‖ := by
    simpa using (summable_quad hr0 hr 4 2 0 (by norm_num))
  have s2 : Summable fun i : ℤ => ‖r ^ (4 * i ^ 2 - 2 * i)‖ := by
    simpa [sub_eq_add_neg] using (summable_quad hr0 hr 4 (-2) 0 (by norm_num))
  have e2 : ∑' i : ℤ, r ^ (4 * i ^ 2 - 2 * i) = ∑' i : ℤ, r ^ (4 * i ^ 2 + 2 * i) := by
    rw [← (Equiv.neg ℤ).tsum_eq fun i : ℤ => r ^ (4 * i ^ 2 + 2 * i)]
    refine tsum_congr fun i => ?_
    simp only [Equiv.neg_apply]; congr 1; ring
  refine tendsto_of_parity ?_ ?_
  · rw [← h1]
    refine ((tendsto_window hq s1).const_mul _).congr fun a => ?_
    unfold durfeeSum durfeeTerm
    congr 1; refine tsum_congr fun k => ?_
    congr 2; push_cast; ring
  · rw [← h1, ← e2]
    refine ((tendsto_window hq s2).const_mul _).congr fun a => ?_
    unfold durfeeSum durfeeTerm
    congr 1; refine tsum_congr fun k => ?_
    congr 2; push_cast; ring

end QOU.QCalculus.GaroufalidisWheelerConnection
