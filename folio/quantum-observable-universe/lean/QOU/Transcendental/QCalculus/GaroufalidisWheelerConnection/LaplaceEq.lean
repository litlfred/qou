import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.BcontEq
import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.EllipticFactorShift

/-!
# `GaroufalidisWheelerConnection`, step 104 of 111: `laplace_eq`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 laplace_eq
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

/-- The discrete Laplace sum times the denominator is `laplaceNum`. -/
theorem laplace_eq {τ : ℂ} (hτ : 0 < τ.im) (z u : ℂ)
    (h : ellipticFactor (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * (e z * e u) ^ 2) ≠ 0) :
    (∑' n : ℤ, laplaceTerm z u τ n) * ellipticFactor (e (τ / 4) ^ 4) (e (τ / 4) ^ 2 * (e z * e u) ^ 2) =
      laplaceNum (e (τ / 4)) (e z * e u) (e u) := by
  have e_npow : ∀ (x : ℂ) (n : ℕ), e x ^ n = e (n * x) := addChar_pow eChar
  have e_neg' : ∀ x : ℂ, e (-x) = (e x)⁻¹ := AddChar.map_neg_eq_inv eChar
  have hr := norm_e_lt hτ
  have hr0 : e (τ / 4) ≠ 0 := e_ne_zero _
  have hx : e z * e u ≠ 0 := mul_ne_zero (e_ne_zero _) (e_ne_zero _)
  have zp : ∀ k : ℤ, e (τ / 4) ^ k = e (k * (τ / 4)) := by
    intro k
    rcases Int.eq_nat_or_neg k with ⟨m, rfl | rfl⟩
    · rw [zpow_natCast, e_npow]; push_cast; rfl
    · rw [zpow_neg, zpow_natCast, e_npow, ← e_neg']; congr 1; push_cast; ring
  rw [← tsum_mul_right]
  refine tsum_congr fun n => ?_
  unfold laplaceTerm
  have a1 : e (τ * ((n : ℂ) * (n + 1) / 4)) = e (τ / 4) ^ (n ^ 2 + n) := by
    rw [zp]; congr 1; push_cast; ring
  have a2 : e (n * τ / 2) = e (τ / 4) ^ (2 * n) := by rw [zp]; congr 1; push_cast; ring
  rw [a1, a2, mul_right_comm]
  have hB := fun h => Bcont_eq hτ (ξ := e (τ / 4) ^ (2 * n) * e u * e z) h
  set r := e (τ / 4)
  set x := e z * e u with hxd
  have hE := ellipticFactor_shift hr0 hr n (mul_ne_zero (pow_ne_zero 2 hr0) (pow_ne_zero 2 hx))
  have b1 : r ^ (2 * n) * e u * e z = r ^ (2 * n) * x := by rw [hxd]; ring
  have b2 : r ^ 2 * (r ^ (2 * n) * x) ^ 2 = r ^ 2 * x ^ 2 * r ^ (4 * n) := by
    rw [mul_pow, ← zpow_natCast (r ^ (2 * n)), ← zpow_mul, show 2 * n * ((2 : ℕ) : ℤ) = 4 * n by push_cast; ring]; ring
  have b3 : r ^ 4 * (r ^ 2 * x ^ 2 * r ^ (4 * n))⁻¹ = r ^ (2 - 4 * n) * (x ^ 2)⁻¹ := by
    rw [mul_inv, mul_inv, zpow_sub₀ hr0, show r ^ (2 : ℤ) = r ^ 2 from zpow_natCast r 2,
      show (4 : ℕ) = 2 + 2 from rfl, pow_add]
    calc _ = r ^ 2 * (r ^ 2 * (r ^ 2)⁻¹) * (x ^ 2)⁻¹ * (r ^ (4 * n))⁻¹ := by ring
      _ = _ := by rw [mul_inv_cancel₀ (pow_ne_zero 2 hr0)]; ring
  rw [b1, b2] at hB
  rw [b1]
  unfold ellipticFactor at hE
  rw [b3] at hE
  have hne : pochInf (r ^ 4) (r ^ 2 * x ^ 2 * r ^ (4 * n)) ≠ 0 := by
    intro h0; apply h; unfold ellipticFactor; rw [hE, h0, zero_mul, mul_zero]
  rw [hB hne]
  unfold ellipticFactor laplaceNumTerm
  rw [hE]
  have c1 : (-(r ^ 2 * x ^ 2)) ^ n = (-1) ^ n * (r ^ (2 * n) * x ^ (2 * n)) := by
    rw [neg_eq_neg_one_mul, mul_zpow, mul_zpow, ← zpow_natCast r 2, ← zpow_natCast x 2, ← zpow_mul, ← zpow_mul]; rfl
  have c2 : (-1 : ℂ) ^ n * (-1) ^ n = 1 := by
    rw [← zpow_add₀ (by norm_num), ← two_mul, zpow_mul]; norm_num
  have c3 : r ^ (n ^ 2 + n) * (r ^ (2 * n) * r ^ (2 * n ^ 2 - 2 * n)) = r ^ (3 * n ^ 2 + n) := by
    rw [← zpow_add₀ hr0, ← zpow_add₀ hr0]; congr 1; ring
  have c4 := inv_mul_cancel₀ hne
  rw [c1, div_eq_mul_inv, ← c3]
  generalize pochInf (r ^ 4) (r ^ 2 * x ^ 2 * r ^ (4 * n)) = P at *
  generalize pochInf (r ^ 4) (r ^ (2 - 4 * n) * (x ^ 2)⁻¹) = P' at *
  linear_combination (r ^ (n ^ 2 + n) * r ^ (2 * n) * r ^ (2 * n ^ 2 - 2 * n) * e u ^ n * x ^ (2 * n) * kernelSeries r (r ^ (2 * n) * x) * P' * ((-1) ^ n * (-1) ^ n)) * c4 +
    (r ^ (n ^ 2 + n) * r ^ (2 * n) * r ^ (2 * n ^ 2 - 2 * n) * e u ^ n * x ^ (2 * n) * kernelSeries r (r ^ (2 * n) * x) * P') * c2

end QOU.QCalculus.GaroufalidisWheelerConnection
