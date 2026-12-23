import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.Theta2Eq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.ThetaProduct
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableQuad
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.PochNeg
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumIntParity

/-!
# `GaroufalidisWheelerConnection`, step 53 of 111: `gauss_psi`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 gauss_psi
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

/-- Gauss's evaluation of the theta series `Σ_i r^{4i²+2i}`. -/
theorem gauss_psi (hr0 : r ≠ 0) (hr : ‖r‖ < 1) :
    (∑' i : ℤ, r ^ (4 * i ^ 2 + 2 * i)) * pochInf (r ^ 2) (r ^ 2) = pochInf (r ^ 4) (r ^ 4) ^ 2 := by
  have hp := norm_sq_lt hr
  have hp0 : r ^ 2 ≠ 0 := pow_ne_zero _ hr0
  have s1 : Summable fun i : ℤ => r ^ (4 * i ^ 2 + 2 * i) := by
    simpa using (summable_quad hr0 hr 4 2 0 (by norm_num)).of_norm
  have s2 : Summable fun i : ℤ => r ^ (4 * i ^ 2 + 6 * i + 2) :=
    (summable_quad hr0 hr 4 6 2 (by norm_num)).of_norm
  have e12 : ∑' i : ℤ, r ^ (4 * i ^ 2 + 6 * i + 2) = ∑' i : ℤ, r ^ (4 * i ^ 2 + 2 * i) := by
    rw [← ((Equiv.neg ℤ).trans (Equiv.subRight 1)).tsum_eq fun i : ℤ => r ^ (4 * i ^ 2 + 2 * i)]
    refine tsum_congr fun i => ?_
    simp only [Equiv.trans_apply, Equiv.neg_apply, Equiv.subRight_apply]
    congr 1; ring
  have s0 : Summable fun k : ℤ => r ^ (k ^ 2 + k) := by
    simpa using (summable_quad hr0 hr 1 1 0 one_pos).of_norm
  have h : ∑' k : ℤ, r ^ (k ^ 2 + k) =
      ∑' i : ℤ, r ^ (4 * i ^ 2 + 2 * i) + ∑' i : ℤ, r ^ (4 * i ^ 2 + 6 * i + 2) := by
    rw [tsum_int_parity s0]
    congr 1 <;> refine tsum_congr fun i => ?_ <;> congr 1 <;> ring
  have ht := theta_product hp0 hp (neg_ne_zero.2 one_ne_zero)
  have hθ : jacobiTheta (-1) (r ^ 2) = ∑' k : ℤ, r ^ (k ^ 2 + k) := by
    rw [theta2_eq]
    refine tsum_congr fun k => ?_
    rw [mul_right_comm, ← mul_zpow]; simp
  have hs := pochInf_shift hp (-1)
  rw [e12, ← hθ, ht, show (-1 : ℂ)⁻¹ = -1 by norm_num, hs, mul_neg_one, neg_one_mul] at h
  have hm := poch_neg hr
  rw [← hm]
  linear_combination (-pochInf (r ^ 2) (r ^ 2) / 2) * h

end QOU.QCalculus.GaroufalidisWheelerConnection
