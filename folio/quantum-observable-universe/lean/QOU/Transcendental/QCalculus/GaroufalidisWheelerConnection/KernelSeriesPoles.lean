import QOU.Transcendental.QCalculus.GaroufalidisWheelerConnection.KernelSeriesEq

/-!
# `GaroufalidisWheelerConnection`, step 37 of 111: `kernelSeries_poles`

One archimedean step per module; the overview is in `GaroufalidisWheelerConnection.lean`.

Archimedean step: T2 kernelSeries_poles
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

/-- The value of `kernelSeries` at the `k`-th pole of the Borel transform, in terms of the first. -/
theorem kernelSeries_poles (hr0 : r ≠ 0) (hr : ‖r‖ < 1) {ε : ℂ} (hε : ε ^ 2 = 1) (k : ℕ) :
    kernelSeries r (ε * (r ^ (2 * k + 1))⁻¹) =
      kernelSeries r (ε * r⁻¹) * qPoch (r ^ 4) k * cCoef (r ^ 4) k * (-ε) ^ k * (r ^ (k ^ 2))⁻¹ := by
  have c_zero : ∀ {q : ℂ}, cCoef q 0 = 1 := by simp [cCoef, qPochFin]
  have hi : ∀ n, r ^ n ≠ 0 := fun n => pow_ne_zero n hr0
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  rcases k with _ | _ | k
  · simp [c_zero, qPoch]
  · have h := kernelSeries_eq hr0 hr (ε * (r ^ 3)⁻¹)
    have h1 := (cCoef_rec (norm_pow_four_lt hr) 0).2
    rw [c_zero] at h1
    have e1 : r ^ 6 * (ε * (r ^ 3)⁻¹) ^ 2 = 1 := by
      rw [mul_pow, hε, one_mul, inv_pow, ← pow_mul, mul_inv_cancel₀ (hi _)]
    have e2 : r ^ 2 * (ε * (r ^ 3)⁻¹) = ε * r⁻¹ := by
      rw [pow_succ r 2, mul_inv]
      calc _ = ε * r⁻¹ * (r ^ 2 * (r ^ 2)⁻¹) := by ring
        _ = _ := by rw [mul_inv_cancel₀ (hi 2), mul_one]
    rw [e1, e2] at h
    simp only [zero_add, mul_one, Nat.reduceAdd, pow_one, one_pow, qPoch, range_one, prod_singleton]
    rw [h]
    linear_combination (-2 * kernelSeries r (ε * r⁻¹)) * e2 + kernelSeries r (ε * r⁻¹) * (ε) * r⁻¹ * h1
  · have h := kernelSeries_eq hr0 hr (ε * (r ^ (2 * (k + 2) + 1))⁻¹)
    have e1 : r ^ 6 * (ε * (r ^ (2 * (k + 2) + 1))⁻¹) ^ 2 = (r ^ (4 * (k + 1)))⁻¹ := by
      rw [mul_pow, hε, one_mul, inv_pow, ← pow_mul,
        show (2 * (k + 2) + 1) * 2 = 6 + 4 * (k + 1) by ring, pow_add, mul_inv,
        mul_inv_cancel_left₀ (hi 6)]
    have e2 : r ^ 2 * (ε * (r ^ (2 * (k + 2) + 1))⁻¹) = ε * (r ^ (2 * (k + 1) + 1))⁻¹ := by
      rw [show 2 * (k + 2) + 1 = 2 + (2 * (k + 1) + 1) by ring, pow_add, mul_inv]
      rw [mul_left_comm, mul_inv_cancel_left₀ (hi 2)]
    have e4 : r ^ 4 * (ε * (r ^ (2 * (k + 2) + 1))⁻¹) = ε * (r ^ (2 * k + 1))⁻¹ := by
      rw [show 2 * (k + 2) + 1 = 4 + (2 * k + 1) by ring, pow_add, mul_inv]
      rw [mul_left_comm, mul_inv_cancel_left₀ (hi 4)]
    have e5 : (2 : ℂ) * r ^ 2 * (ε * (r ^ (2 * (k + 2) + 1))⁻¹) =
        2 * (ε * (r ^ (2 * (k + 1) + 1))⁻¹) := by rw [← e2]; ring
    rw [e1, e4, e5, e2, ih k (by omega), ih (k + 1) (by omega)] at h
    have c := (cCoef_rec (norm_pow_four_lt hr) k).1
    rw [h, qPoch_succ _ (k + 1), qPoch_succ _ k]
    have x1 : (r ^ (4 * (k + 1)))⁻¹ * (r ^ (k ^ 2))⁻¹ = (r ^ ((k + 1 + 1) ^ 2))⁻¹ := by
      rw [← mul_inv, ← pow_add]; congr 2; ring
    have x2 : (r ^ (2 * (k + 1) + 1))⁻¹ * (r ^ ((k + 1) ^ 2))⁻¹ = (r ^ ((k + 1 + 1) ^ 2))⁻¹ := by
      rw [← mul_inv, ← pow_add]; congr 2; ring
    have x3 : (r ^ 4) ^ (k + 1) * (r ^ ((k + 1 + 1) ^ 2))⁻¹ = (r ^ (k ^ 2))⁻¹ := by
      rw [← x1, ← pow_mul, mul_inv_cancel_left₀ (hi _)]
    have x4 : (-ε) ^ (k + 1 + 1) = (-ε) ^ k := by
      rw [pow_add, pow_add, mul_assoc, ← pow_two, pow_one, neg_sq, hε, mul_one]
    have x5 : (-ε) ^ (k + 1) * ε = -(-ε) ^ k := by
      rw [pow_succ, mul_assoc, neg_mul, ← pow_two, hε]; ring
    rw [x4]
    generalize (r ^ ((k + 1 + 1) ^ 2))⁻¹ = X at *
    generalize (r ^ (k ^ 2))⁻¹ = Y at *
    generalize (r ^ ((k + 1) ^ 2))⁻¹ = Z at *
    generalize (r ^ (4 * (k + 1)))⁻¹ = logWeight at *
    generalize (r ^ (2 * (k + 1) + 1))⁻¹ = V at *
    generalize kernelSeries r (ε * r⁻¹) = N0 at *
    generalize qPoch (r ^ 4) k = P0 at *
    generalize (-ε) ^ (k + 1) = E1 at *
    generalize (-ε) ^ k = E0 at *
    generalize cCoef (r ^ 4) k = c0 at *
    generalize cCoef (r ^ 4) (k + 1) = c1 at *
    generalize cCoef (r ^ 4) (k + 2) = c2 at *
    generalize (r ^ 4) ^ (k + 1) = Q1 at *
    linear_combination (-N0 * P0 * c0 * E0) * x1 - N0 * P0 * c0 * E0 * x3 -
      2 * N0 * P0 * (1 - Q1) * c1 * ε * E1 * x2 - 2 * N0 * P0 * (1 - Q1) * c1 * X * x5 -
      N0 * P0 * (1 - Q1) * E0 * X * c

end QOU.QCalculus.GaroufalidisWheelerConnection
