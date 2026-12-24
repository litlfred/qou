/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FiveTwoStokesQSeries
import MathlibExt.ArrayThree

/-!
# The Stokes matrices of `5₂` over any commutative ring

`QCalculus.FiveTwoStokesQSeries` defines the series `y^k_μ` and `z^k_κ`, `k = 0, 1, 2`, and proves
their recursions. This file treats their bilinear relations, over any commutative ring and to all
orders in `q`.

* `pairing`: a bilinear expression in the two families does not depend on the index. This is
  `QDifferenceDuality.concomitant_eq_of_limit`, the comparison with the limit `κ → ∞`.
* `orthogonality`: the relation `B K⁻¹ Aᵀ = M⁻¹` between the matrices `A`, `B` of the two
  families, for every row index.
* `det_A`, `det_B`: both matrices have determinant `1`.
* `det_stokesPlus`, `det_stokesMinus`, `tr_stokesPlus_mul_stokesMinus`: the Stokes matrices have
  determinant `1` and satisfy `(S⁺)ᵀ S⁻ = 1`.
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries Finset QDifferenceDuality
open QCalculus.FigureEightStokesQSeries (invQPoch qPoch qPoch_mul_invQPoch constantCoeff_invQPoch)

variable (R : Type*) [CommRing R]

local notation "q" => (PowerSeries.X : PowerSeries R)

/-! ### The limits of the series -/

lemma invQPoch_zero : invQPoch R 0 = 1 := by
  simpa [qPoch] using qPoch_mul_invQPoch R 0

lemma y_sub_dvd (k μ : ℕ) : q ^ μ ∣ y R k μ - weight R k 0 μ := by
  rw [y, qSum_succ (adm_plus R k μ)]
  have h : plusTerm R k μ 0 = weight R k 0 μ := by simp [plusTerm, invQPoch_zero]
  rw [h, add_sub_cancel_left]
  exact dvd_qSum fun n =>
    ((pow_dvd_pow _ (by nlinarith [Nat.zero_le (n * μ)])).mul_right _).mul_right _

lemma z_sub_dvd (k κ : ℕ) : q ^ κ ∣ z R k κ - weight R k 0 κ := by
  rw [z, qSum_succ (adm_minus R k κ)]
  have h : minusTerm R k κ 0 = weight R k 0 κ := by simp [minusTerm, invQPoch_zero]
  rw [h, add_sub_cancel_left]
  exact dvd_qSum fun n => (((pow_dvd_pow _
    (by nlinarith [Nat.zero_le (n * κ), Nat.zero_le ((n + 1) * (n + 1 - 1) / 2)])).mul_left
      _).mul_right _).mul_right _

/-- The coefficients of the equation of `5₂`, as in `QDifferenceDuality.coeffs`. -/
noncomputable def eqCoeff (i k : ℕ) : R⟦X⟧ :=
  match i with
  | 0 => -1
  | 1 => 3
  | 2 => -3 + q ^ (k - 1)
  | 3 => 1
  | _ => 0

/-- The coefficients in the limit: those of `(S - 1)³`. -/
noncomputable def limCoeff (i : ℕ) : R⟦X⟧ :=
  match i with
  | 0 => -1
  | 1 => 3
  | 2 => -3
  | 3 => 1
  | _ => 0

/-- **The pairing of the two sides.** The bilinear expression on the left does not depend on `κ`,
and its value is that of the limiting weights. -/
theorem pairing (k l κ : ℕ) :
    y R k κ * z R l (κ + 2) + y R k (κ + 1) * z R l κ + y R k (κ + 2) * z R l (κ + 1) +
        (q ^ κ - 3) * (y R k (κ + 1) * z R l (κ + 1)) =
      weight R k 0 0 * weight R l 0 2 + weight R k 0 1 * weight R l 0 0 +
        weight R k 0 2 * weight R l 0 1 - 3 * (weight R k 0 1 * weight R l 0 1) := by
  have h := concomitant_eq_of_limit 1 (eqCoeff R) (fun i _ => limCoeff R i) (y R k) (z R l)
    (weight R k 0) (weight R l 0) ?_ ?_ ?_ ?_ ?_
    (fun j => (pow_dvd_pow _ (by omega)).trans (y_sub_dvd R k j))
    (fun j => (pow_dvd_pow _ (by omega)).trans (z_sub_dvd R l j)) κ
  · have r := y_recursion R k κ
    have w := weight_diff_zero R k 0
    simp only [concomitant, sum_range_succ, sum_range_zero, eqCoeff, limCoeff, zero_add,
      add_zero] at h
    simp only [show κ + 1 + 2 + 1 - 3 = κ + 1 by omega, show κ + 1 + 2 + 2 - 3 = κ + 2 by omega,
      show κ + 1 + 2 - 3 = κ by omega, show κ + 1 + 2 - 1 = κ + 2 by omega,
      show κ + 1 + 2 - 2 = κ + 1 by omega, show κ + 1 + 2 + 1 - 2 = κ + 2 by omega,
      show κ + 1 - 1 = κ by omega, show κ + 2 - 1 = κ + 1 by omega,
      show κ + 1 + 1 = κ + 2 by omega, show κ + 1 + 2 = κ + 3 by omega,
      show 1 + 2 + 1 - 3 = 1 by omega, show 1 + 2 + 2 - 3 = 2 by omega,
      show 1 + 2 - 3 = 0 by omega, show 1 + 1 = 2 by omega,
      show 1 + 2 = 3 by omega] at h
    simp only [zero_add] at w
    linear_combination h - z R l (κ + 2) * r - weight R l 0 2 * w
  · intro κ
    have r := y_recursion R k (κ + 1)
    simp only [sum_range_succ, sum_range_zero, eqCoeff]
    rw [show κ + 1 + 2 - 1 = κ + 1 + 1 by omega, r]; ring
  · intro κ
    have r := z_recursion R l κ
    simp only [sum_range_succ, sum_range_zero, eqCoeff]
    rw [show κ + 1 + 2 - 0 = κ + 3 by omega, show κ + 1 + 2 - 1 = κ + 2 by omega,
      show κ + 1 + 2 - 2 = κ + 1 by omega, show κ + 1 + 2 - 3 = κ by omega,
      show κ + 1 - 1 = κ by omega, r]; ring
  · intro κ
    have r := weight_diff_zero R k (κ + 1)
    simp only [sum_range_succ, sum_range_zero, limCoeff, add_zero]
    linear_combination -r
  · intro κ
    have r := weight_diff_zero R l κ
    simp only [sum_range_succ, sum_range_zero, limCoeff]
    rw [show κ + 1 + 2 - 0 = κ + 3 by omega, show κ + 1 + 2 - 1 = κ + 2 by omega,
      show κ + 1 + 2 - 2 = κ + 1 by omega, show κ + 1 + 2 - 3 = κ by omega]
    linear_combination r
  · intro i k
    rcases i with _ | _ | _ | _ | i <;> simp [eqCoeff, limCoeff]

open ArrayThree Mat3

/-! ### The orthogonality relation -/

/-- The three columns `y⁰, y¹, y²` in the rows `κ, κ+1, κ+2`. -/
noncomputable def A (κ : ℕ) : Mat3 R⟦X⟧ :=
  ⟨y R 0 κ, y R 1 κ, y R 2 κ, y R 0 (κ + 1), y R 1 (κ + 1), y R 2 (κ + 1),
    y R 0 (κ + 2), y R 1 (κ + 2), y R 2 (κ + 2)⟩

/-- The three columns `z⁰, z¹, z²` in the rows `κ, κ+1, κ+2`. -/
noncomputable def B (κ : ℕ) : Mat3 R⟦X⟧ :=
  ⟨z R 0 κ, z R 1 κ, z R 2 κ, z R 0 (κ + 1), z R 1 (κ + 1), z R 2 (κ + 1),
    z R 0 (κ + 2), z R 1 (κ + 2), z R 2 (κ + 2)⟩

/-- The matrix of the bilinear concomitant. -/
noncomputable def con (κ : ℕ) : Mat3 R⟦X⟧ := ⟨0, 0, 1, 1, q ^ κ - 3, 0, 0, 1, 0⟩

/-- The inverse of `con`. -/
noncomputable def conInv (κ : ℕ) : Mat3 R⟦X⟧ := ⟨0, 1, 3 - q ^ κ, 0, 0, 1, 1, 0, 0⟩

/-- The value of the pairing on the integral basis. -/
noncomputable def gram : Mat3 R⟦X⟧ := ⟨0, 0, 1, 0, -1, 0, 1, 1, -3 * E2 R 0⟩

/-- The inverse of `gram`. -/
noncomputable def gramInv : Mat3 R⟦X⟧ := ⟨3 * E2 R 0, 1, 1, 0, -1, 0, 1, 0, 0⟩

lemma con_mul_conInv (κ : ℕ) : mul (con R κ) (conInv R κ) = one := by
  apply Mat3.ext <;> simp only [mul, con, conInv, one] <;> ring1

lemma gramInv_mul_gram : mul (gramInv R) (gram R) = one := by
  apply Mat3.ext <;> simp only [mul, gramInv, gram, one] <;> ring1

/-- `Aᵀ M B = K`. -/
theorem tr_A_con_B (κ : ℕ) : mul (tr (A R κ)) (mul (con R κ) (B R κ)) = gram R := by
  have h2 := two_mul_T R 0
  have c0 : ((0 : ℕ).choose 2 : R⟦X⟧) = 0 := by norm_num
  have c1 : ((1 : ℕ).choose 2 : R⟦X⟧) = 0 := by norm_num
  have c2 : ((2 : ℕ).choose 2 : R⟦X⟧) = 1 := by norm_num
  apply Mat3.ext <;> simp only [mul, tr, A, B, con, gram]
  · have h := pairing R 0 0 κ
    simp only [weight] at h; linear_combination h
  · have h := pairing R 0 1 κ
    simp only [weight] at h; push_cast at h; linear_combination h
  · have h := pairing R 0 2 κ
    simp only [weight, c0, c1, c2] at h; push_cast at h; linear_combination h
  · have h := pairing R 1 0 κ
    simp only [weight] at h; push_cast at h; linear_combination h
  · have h := pairing R 1 1 κ
    simp only [weight] at h; push_cast at h; linear_combination h
  · have h := pairing R 1 2 κ
    simp only [weight, c0, c1, c2] at h; push_cast at h; linear_combination h
  · have h := pairing R 2 0 κ
    simp only [weight, c0, c1, c2] at h; push_cast at h; linear_combination h
  · have h := pairing R 2 1 κ
    simp only [weight, c0, c1, c2] at h; push_cast at h; linear_combination h
  · have h := pairing R 2 2 κ
    simp only [weight, c0, c1, c2] at h; push_cast at h; linear_combination h - 3 * h2

/-- **Orthogonality, to all orders and for every row index**: `B K⁻¹ Aᵀ = M⁻¹`. -/
theorem orthogonality (κ : ℕ) :
    mul (B R κ) (mul (gramInv R) (tr (A R κ))) = conInv R κ := by
  have h1 : mul (mul (gramInv R) (tr (A R κ))) (mul (con R κ) (B R κ)) = one := by
    rw [ArrayThree.Mat3.mul_assoc, tr_A_con_B, gramInv_mul_gram]
  have h2 := mul_eq_one_comm h1
  have h3 := mul_eq_one_comm (con_mul_conInv R κ)
  rw [ArrayThree.Mat3.mul_assoc] at h2
  calc _ = mul (mul (conInv R κ) (con R κ)) (mul (B R κ) (mul (gramInv R) (tr (A R κ)))) := by
        rw [h3, ArrayThree.Mat3.one_mul]
    _ = _ := by rw [ArrayThree.Mat3.mul_assoc, h2, ArrayThree.Mat3.mul_one]

/-! ### The determinants -/

lemma det_A_succ (κ : ℕ) : det (A R (κ + 1)) = det (A R κ) := by
  have h0 := y_recursion R 0 κ
  have h1 := y_recursion R 1 κ
  have h2 := y_recursion R 2 κ
  simp only [det, A, show κ + 1 + 1 = κ + 2 by omega, show κ + 1 + 2 = κ + 3 by omega]
  rw [h0, h1, h2]; ring

/-- The matrix of the limiting weights. -/
noncomputable def limA (κ : ℕ) : Mat3 R⟦X⟧ :=
  ⟨weight R 0 0 κ, weight R 1 0 κ, weight R 2 0 κ,
    weight R 0 0 (κ + 1), weight R 1 0 (κ + 1), weight R 2 0 (κ + 1),
    weight R 0 0 (κ + 2), weight R 1 0 (κ + 2), weight R 2 0 (κ + 2)⟩

lemma det_limA (κ : ℕ) : det (limA R κ) = 1 := by
  simp only [det, limA, weight]
  rw [choose_shift_two, choose_shift]
  push_cast; ring

/-- **The determinant is `1` in the integral basis**, for every row index. -/
theorem det_A (κ : ℕ) : det (A R κ) = 1 := by
  have const : ∀ κ m, det (A R (κ + m)) = det (A R κ) := fun κ m => by
    induction m with
    | zero => rfl
    | succ m ih => rw [← add_assoc, det_A_succ, ih]
  rw [← sub_eq_zero]
  ext m
  have h : q ^ (m + 1) ∣ det (A R (κ + (m + 1))) - det (limA R (κ + (m + 1))) := by
    refine dvd_det_sub fun I hI => ?_
    have d : ∀ k j, m + 1 ≤ j →
        Ideal.Quotient.mk I (y R k j) = Ideal.Quotient.mk I (weight R k 0 j) := fun k j hj =>
      Ideal.Quotient.eq.2 (I.mem_of_dvd ((pow_dvd_pow q hj).trans (y_sub_dvd R k j)) hI)
    simp only [ArrayThree.Mat3.map, A, limA]
    simp only [d _ (κ + (m + 1)) (by omega), d _ (κ + (m + 1) + 1) (by omega),
      d _ (κ + (m + 1) + 2) (by omega)]
  rw [const, det_limA] at h
  simpa using X_pow_dvd_iff.1 h m (by omega)

/-- `det B = 1` as well, by the pairing. -/
theorem det_B (κ : ℕ) : det (B R κ) = 1 := by
  have h := congrArg det (tr_A_con_B R κ)
  rw [det_mul, det_mul, det_tr, det_A] at h
  have h1 : det (con R κ) = 1 := by simp only [det, con]; ring
  have h2 : det (gram R) = 1 := by simp only [det, gram]; ring
  rw [h1, h2] at h
  linear_combination h

/-! ### The Stokes matrices -/

/-- The form that pairs the two sides in the Stokes matrices, in the integral basis. -/
noncomputable def stokesForm : Mat3 R⟦X⟧ := ⟨3 * E2 R 0, 0, 1, 0, 1, 0, 1, 0, 0⟩

/-- The row reversal in `W_m(q⁻¹)`. -/
noncomputable def flip : Mat3 R⟦X⟧ := ⟨0, 0, 1, 0, 1, 0, 1, 0, 0⟩

/-- The left factor of `S⁺`. -/
noncomputable def leftPlus : Mat3 R⟦X⟧ := ⟨0, 1, 0, 0, 1, 1, -1, 0, 0⟩

/-- The right factor of `S⁺`. -/
noncomputable def rightPlus : Mat3 R⟦X⟧ := ⟨0, 0, -1, 1, 1, 0, 0, 1, 0⟩

/-- The left factor of `S⁻`. -/
noncomputable def leftMinus : Mat3 R⟦X⟧ := ⟨0, 3, -1, 0, -1, 0, 1, 0, 0⟩

/-- The right factor of `S⁻`. -/
noncomputable def rightMinus : Mat3 R⟦X⟧ := ⟨0, 0, 1, 3, -1, 0, -1, 0, 0⟩

/-- The Stokes matrix `S⁺(q)`, a matrix of power series over any commutative ring. -/
noncomputable def stokesPlus : Mat3 R⟦X⟧ :=
  mul (leftPlus R) (mul (flip R) (mul (B R 0) (mul (stokesForm R)
    (mul (tr (A R 0)) (rightPlus R)))))

/-- The Stokes matrix `S⁻(q)`. -/
noncomputable def stokesMinus : Mat3 R⟦X⟧ :=
  mul (leftMinus R) (mul (A R 0) (mul (stokesForm R)
    (mul (tr (B R 0)) (mul (flip R) (rightMinus R)))))

/-- **`det S⁺(q) = 1` to all orders in `q`.** -/
theorem det_stokesPlus : det (stokesPlus R) = 1 := by
  simp only [stokesPlus, det_mul, det_tr, det_A, det_B]
  simp only [det, leftPlus, flip, stokesForm, rightPlus]; ring

/-- **`det S⁻(q) = 1` to all orders in `q`.** -/
theorem det_stokesMinus : det (stokesMinus R) = 1 := by
  simp only [stokesMinus, det_mul, det_tr, det_A, det_B]
  simp only [det, leftMinus, flip, stokesForm, rightMinus]; ring

/-- The orthogonality relation, solved for the inner product of the two sides. -/
lemma tr_B_con_A (κ : ℕ) : mul (tr (B R κ)) (mul (tr (con R κ)) (A R κ)) = tr (gram R) := by
  rw [← tr_A_con_B R κ, tr_mul, tr_mul, tr_tr, ArrayThree.Mat3.mul_assoc]

/-- **`S⁺(q)ᵀ S⁻(q) = 1` to all orders in `q`.** -/
theorem tr_stokesPlus_mul_stokesMinus : mul (tr (stokesPlus R)) (stokesMinus R) = one := by
  have hf : tr (stokesForm R) = stokesForm R := rfl
  have h1 : mul (flip R) (mul (tr (leftPlus R)) (leftMinus R)) =
      smul (-1) (tr (con R 0)) := by
    apply Mat3.ext <;> simp only [mul, smul, tr, flip, leftPlus, leftMinus, con, pow_zero] <;> ring1
  have hfl : tr (flip R) = flip R := rfl
  have h2 : mul (stokesForm R) (mul (tr (gram R)) (stokesForm R)) = tr (gramInv R) := by
    apply Mat3.ext <;> simp only [mul, tr, stokesForm, gram, gramInv] <;> ring1
  have h3 : mul (tr (rightPlus R)) (mul (tr (conInv R 0)) (mul (flip R) (rightMinus R))) =
      smul (-1) one := by
    apply Mat3.ext <;>
      simp only [mul, smul, tr, flip, rightPlus, rightMinus, conInv, one, pow_zero] <;> ring1
  have h4 : mul (A R 0) (mul (tr (gramInv R)) (tr (B R 0))) = tr (conInv R 0) := by
    rw [← orthogonality R 0, tr_mul, tr_mul, tr_tr, ArrayThree.Mat3.mul_assoc]
  have e : mul (tr (stokesPlus R)) (stokesMinus R) =
      mul (tr (rightPlus R)) (mul (mul (A R 0) (mul (mul (stokesForm R)
        (mul (mul (tr (B R 0)) (mul (mul (flip R) (mul (tr (leftPlus R)) (leftMinus R)))
          (A R 0))) (stokesForm R))) (tr (B R 0)))) (mul (flip R) (rightMinus R))) := by
    simp only [stokesPlus, stokesMinus, tr_mul, tr_tr, hf, hfl, ArrayThree.Mat3.mul_assoc]
  rw [e, h1]
  simp only [ArrayThree.Mat3.smul_mul, ArrayThree.Mat3.mul_smul]
  rw [tr_B_con_A, h2, h4, h3]
  apply Mat3.ext <;> simp [smul, one]

end QCalculus.FiveTwoStokesQSeries
