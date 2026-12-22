import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesPow
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.TsumMulTsumShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.SummableTheta

/-!
# `GaroufalidisWheelerConnection`, step 87 of 111: `laplaceNum_one`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 laplaceNum_one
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

/-- value of `Φ` at `x = 1` -/
theorem laplaceNum_one (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {s : ℂ} (hs : s ≠ 0) :
    s * laplaceNum r 1 s = pochInf (r ^ 2) (r ^ 2) * pochInf (r ^ 4) (r ^ 2) ^ 2 *
      (jacobiTheta (s * (r ^ 2)⁻¹) (r ^ 4) * inverseSquareSeries r s) := by
  have theta_term : ∀ {r : ℂ} (x : ℂ) (k : ℤ),
      jacobiThetaTerm x (r ^ 4) k = (-1) ^ k * r ^ (2 * k ^ 2 + 2 * k) * x ^ k :=
    fun x k => theta_summand_pow_four _ x k
  have hq := norm_pow_four_lt hr
  obtain ⟨K, h1, hK⟩ := exists_inv_bound hq
  set u : ℤ → ℂ := fun j => (-1) ^ j * r ^ (2 * j ^ 2) * s ^ j with hu
  set g : ℕ → ℂ := fun k => (-1) ^ k * r ^ (2 * (k : ℤ) ^ 2 + 2 * k) * ((qPoch (r ^ 4) k)⁻¹) ^ 2 * s ^ (k + 1) with hg
  have m1 : ∀ j : ℤ, ‖(-1 : ℂ) ^ j‖ = 1 := fun j => by rw [norm_zpow, norm_neg, norm_one, one_zpow]
  have s0 := summable_theta hr0 hr 2 0 two_pos hs
  have s2 := (summable_theta hr0 hr 2 2 two_pos hs).comp_injective (Nat.cast_injective (R := ℤ))
  have su : Summable fun j => ‖u j‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun j => ?_) s0
    simp only [hu]; rw [mul_assoc, norm_mul, m1, one_mul, zero_mul, add_zero]
    exact le_mul_of_one_le_left (norm_nonneg _) (by linarith [(Nat.cast_nonneg j.natAbs : (0:ℝ) ≤ _)])
  have sg : Summable fun k => ‖g k‖ := by
    refine Summable.of_nonneg_of_le (fun _ => norm_nonneg _) (fun k => ?_) (s2.mul_left (K ^ 2 * ‖s‖))
    simp only [Function.comp_apply, Int.natAbs_natCast, hg]
    have hk : (0:ℝ) ≤ k := Nat.cast_nonneg k
    have b := pow_le_pow_left₀ (norm_nonneg _) (hK k) 2
    rw [norm_mul, norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_pow _ 2, zpow_natCast,
      norm_mul, pow_succ s k, norm_mul]
    calc _ ≤ ‖r ^ (2 * (k : ℤ) ^ 2 + 2 * k)‖ * K ^ 2 * (‖s ^ k‖ * ‖s‖) := by gcongr
      _ = K ^ 2 * ‖s‖ * (1 * (‖r ^ (2 * (k : ℤ) ^ 2 + 2 * k)‖ * ‖s ^ k‖)) := by ring
      _ ≤ _ := by gcongr; linarith
  have eθ : jacobiTheta (s * (r ^ 2)⁻¹) (r ^ 4) = ∑' j, u j := by
    refine tsum_congr fun j => ?_
    have : r ^ (2 * j) ≠ 0 := zpow_ne_zero _ hr0
    rw [theta_term, mul_zpow, inv_zpow, ← zpow_natCast r 2, ← zpow_mul, zpow_add₀ hr0]
    push_cast
    calc _ = (-1) ^ j * r ^ (2 * j ^ 2) * s ^ j * (r ^ (2 * j) * (r ^ (2 * j))⁻¹) := by ring
      _ = _ := by rw [mul_inv_cancel₀ this, mul_one]
  obtain ⟨c, hc⟩ := tsum_mul_tsum_shift su sg
  change _ = _ * (_ * ∑' k, g k)
  rw [eθ, hc, laplaceNum, ← tsum_mul_left, ← tsum_mul_left]
  refine tsum_congr fun n => ?_
  have hE := ellipticFactor_shift hr0 hr n (y := r ^ 2) (pow_ne_zero 2 hr0)
  have a1 : r ^ 4 * (r ^ 2)⁻¹ = r ^ 2 := by
    rw [show (4:ℕ) = 2 + 2 from rfl, pow_add, mul_assoc, mul_inv_cancel₀ (pow_ne_zero 2 hr0), mul_one]
  have a2 : r ^ 2 * r ^ (4 * n) = r ^ (4 * n + 2) := by
    rw [← zpow_natCast r 2, ← zpow_add₀ hr0]; congr 1; push_cast; ring
  have a3 : r ^ 4 * (r ^ (4 * n + 2))⁻¹ = r ^ (2 - 4 * n) := by
    rw [← zpow_natCast r 4, ← zpow_neg, ← zpow_add₀ hr0]; congr 1; push_cast; ring
  have a4 : (-r ^ 2) ^ n = (-1) ^ n * r ^ (2 * n) := by
    rw [neg_eq_neg_one_mul, mul_zpow, ← zpow_natCast r 2, ← zpow_mul]; rfl
  unfold ellipticFactor at hE
  rw [a1, a2, a3, a4] at hE
  have hPt : laplaceNumTerm r 1 s n = r ^ (3 * n ^ 2 + n) * s ^ n * kernelSeries r (r ^ (2 * n)) *
      pochInf (r ^ 4) (r ^ (2 - 4 * n)) := by
    unfold laplaceNumTerm; rw [one_zpow, mul_one, one_pow, inv_one, mul_one, mul_one]
  rw [hPt, kernelSeries_pow hr0 hr, pow_two (pochInf (r ^ 4) (r ^ 2)), hE]
  generalize pochInf (r ^ 4) (r ^ (2 - 4 * n)) = P1
  generalize pochInf (r ^ 4) (r ^ (4 * n + 2)) = P2
  have hA : (-1) ^ n * r ^ (2 * n) * r ^ (2 * n ^ 2 - 2 * n) * ∑' k : ℕ, u (n - k) * g k =
      r ^ (3 * n ^ 2 + n) * s ^ (n + 1) * durfeeSum r n := by
    unfold durfeeSum
    rw [← tsum_mul_left, ← tsum_mul_left]
    refine tsum_congr fun k => ?_
    simp only [hu, hg, durfeeTerm]
    have c1 : (-1 : ℂ) ^ n * ((-1) ^ (n - k) * (-1) ^ k) = 1 := by
      rw [← zpow_natCast (-1 : ℂ) k, ← zpow_add₀ (by norm_num), ← zpow_add₀ (by norm_num),
        show n + (n - k + k) = 2 * n by ring, zpow_mul]; norm_num
    have c2 : s ^ (n - k) * s ^ (k + 1) = s ^ (n + 1) := by
      rw [← zpow_natCast s (k + 1), ← zpow_add₀ hs]; congr 1; push_cast; ring
    have c3 : r ^ (2 * n) * r ^ (2 * n ^ 2 - 2 * n) * (r ^ (2 * (n - k) ^ 2) * r ^ (2 * (k : ℤ) ^ 2 + 2 * k)) =
        r ^ (3 * n ^ 2 + n) * r ^ ((2 * (k : ℤ) - n) ^ 2 + (2 * k - n)) := by
      rw [← zpow_add₀ hr0, ← zpow_add₀ hr0, ← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; ring
    rw [← c2]
    linear_combination (((qPoch (r ^ 4) k)⁻¹) ^ 2 * (s ^ (n - k) * s ^ (k + 1)) * (r ^ (2 * n) * r ^ (2 * n ^ 2 - 2 * n) * (r ^ (2 * (n - k) ^ 2) * r ^ (2 * (k : ℤ) ^ 2 + 2 * k)))) * c1 +
      (((qPoch (r ^ 4) k)⁻¹) ^ 2 * (s ^ (n - k) * s ^ (k + 1))) * c3
  rw [zpow_add_one₀ hs] at hA
  linear_combination (-(pochInf (r ^ 2) (r ^ 2) * P2 * P1)) * hA

end QOU.QCalculus.GaroufalidisWheelerConnection
