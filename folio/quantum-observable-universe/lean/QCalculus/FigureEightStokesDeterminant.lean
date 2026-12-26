/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import QCalculus.FigureEightRotated3DIndexConvention
import QCalculus.FigureEightStokesQSeries

/-!
# Integrality and determinant of the Stokes q-series of `4₁`

`QCalculus.FigureEightStokesQSeries` defines the matrix `W = W_{-1}(q)` and the doubled Stokes
matrices `2 S^±(q)` of the figure-eight knot as formal power series over a commutative ring `R`,
and computes their constant terms. This file treats all orders in `q`.

* `G_recursion`: both columns satisfy the same three-term recursion in `m`,
  `G_{m+1} = (2 - q^m) G_m - G_{m-1}`. For `G⁰` this is a shift of the summation index, since
  `q^n - 2 + q^{-n} = q^{-n} (1 - q^n)²` cancels one factor `(1 - q^n)²` of `(q;q)_n²`. For `G¹`
  the extra terms come from the weight `2m + E₁ + 2 Σ_{j ≤ n} (1 + q^j)/(1 - q^j)`, and they
  cancel because `q^{-n} (1 - q^n)² (1 + q^n)/(1 - q^n) = q^{-n} - q^n`.
* `casoratian_eq_two`, `det_wEntries`: the `2 × 2` determinant of two consecutive rows does not depend on
  `m`, by the recursion. As `m` grows, `G⁰_m → 1` and `G¹_m - 2m → E₁` in the `q`-adic topology,
  so the determinant is `2`. This is Theorem 9 of Garoufalidis, Gu and Mariño. Its case `m ≥ 0`
  is `QCalculus.GGMFigureEight.det_WR`, for a separate definition of the series; the Stokes
  matrices need the row `m = -1`, which is proved here for the series of the base file.
* `stokesPlus`, `stokesMinus`, `two_smul_stokesPlus`, `two_smul_stokesMinus`: the halves exist over
  any `R`. The products are those of `twoStokesPlus` and `twoStokesMinus`, written with the
  ring-level record `Mat2` for the entries of `W` (`wEntries_eq`). The weight of `G¹` is `1` plus twice a series, so `G¹ = G⁰ + 2H` and every entry of
  `W J Wᵀ` is visibly even.
* `det_stokesPlus`, `det_stokesMinus`: `det S^± = 1` when `2` is not a zero divisor in `R`.
* `trp_stokesPlus_mul_stokesMinus`: `(S⁺)ᵀ S⁻ = 1` under the same condition.
* `figureEight_stokes_all_orders`: the statements together.

The identification of these series with the Stokes matrices of a resummed perturbative series is
analytic, is cited in the base file, and is not used here.

-- Ref: [garoufalidis-gu-marino2023peacock]
-/

namespace QCalculus.FigureEightStokesQSeries

open PowerSeries Finset
open QCalculus.FigureEightRotated3DIndexConvention

variable (R : Type*) [CommRing R]

local notation "q" => (PowerSeries.X : PowerSeries R)

/-! ### The recursion in `m` -/

lemma expo_succ (k n : ℕ) : expo (k + 1) n = expo k n + n := by
  unfold expo; ring

lemma expo_shift (k n : ℕ) : expo k (n + 1) = expo (k + 1) n + k := by
  have h : (n + 1) * n / 2 = n * (n - 1) / 2 + n := by
    rcases n with _ | n
    · rfl
    · have : (n + 1 + 1) * (n + 1) = (n + 1) * n + (n + 1) * 2 := by ring
      rw [this, Nat.add_mul_div_right _ _ (by norm_num)]; rfl
  unfold expo
  rw [Nat.add_sub_cancel, h]; ring

lemma one_sub_mul_inv (j : ℕ) :
    (1 - q ^ (j + 1)) * invOfUnit (1 - q ^ (j + 1)) (1 : Rˣ) = 1 :=
  mul_invOfUnit _ _ (by simp)

lemma one_sub_mul_ratio (j : ℕ) : (1 - q ^ (j + 1)) * ratio R j = 1 + q ^ (j + 1) := by
  unfold ratio
  linear_combination (1 + q ^ (j + 1)) * one_sub_mul_inv R j

lemma invQPoch_succ_mul (n : ℕ) : invQPoch R (n + 1) * (1 - q ^ (n + 1)) = invQPoch R n := by
  have h1 := qPoch_mul_invQPoch R (n + 1)
  have h0 := qPoch_mul_invQPoch R n
  have hs : qPoch R (n + 1) = qPoch R n * (1 - q ^ (n + 1)) := by
    unfold qPoch; rw [prod_range_succ]
  rw [hs] at h1
  linear_combination invQPoch R n * h1 - invQPoch R (n + 1) * (1 - q ^ (n + 1)) * h0

lemma weight1_succ_left (k n : ℕ) : weight1 R (k + 1) n = weight1 R k n + 2 := by
  unfold weight1
  have : C (2 * (((k + 1 : ℕ) : R) - 1)) = C (2 * ((k : R) - 1)) + (2 : PowerSeries R) := by
    rw [show (2 : PowerSeries R) = C (2 : R) from (map_ofNat C 2).symm, ← map_add]
    congr 1; push_cast; ring
  rw [this]; ring

lemma weight1_succ_right (k n : ℕ) :
    weight1 R k (n + 1) = weight1 R k n + 2 * ratio R n := by
  unfold weight1; rw [sum_range_succ]; ring

/-- The second difference in `m` of the zeroth term vanishes. -/
lemma term_zero_diff (j k : ℕ) :
    term R j (k + 2) 0 - 2 * term R j (k + 1) 0 + term R j k 0 = 0 := by
  have h1 := weight1_succ_left R k 0
  have h2 := weight1_succ_left R (k + 1) 0
  unfold term
  split_ifs
  · simp [expo]; ring
  · simp only [expo, Nat.mul_zero, Nat.zero_mul, Nat.zero_div, Nat.add_zero]
    rw [h2, h1]; ring

/-- The second difference in `m` shifts the summation index. -/
lemma term_succ_diff (j k n : ℕ) :
    term R j (k + 2) (n + 1) - 2 * term R j (k + 1) (n + 1) + term R j k (n + 1)
      = -(q ^ k * term R j (k + 1) n) := by
  have e1 : expo (k + 1) (n + 1) = expo (k + 1) n + k + (n + 1) := by
    rw [expo_succ, expo_shift]
  have e2 : expo (k + 2) (n + 1) = expo (k + 1) n + k + (n + 1) + (n + 1) := by
    rw [expo_succ, e1]
  have hP := invQPoch_succ_mul R n
  have hr := one_sub_mul_ratio R n
  have w1 := weight1_succ_left R k (n + 1)
  have w2 := weight1_succ_left R (k + 1) (n + 1)
  have w3 := weight1_succ_right R k n
  have w4 := weight1_succ_left R k n
  unfold term
  rw [e2, e1, expo_shift]
  split_ifs
  · rw [← hP]; ring
  · rw [w2, w1, w3, w4, ← hP]
    linear_combination (-(-1) ^ n * q ^ (expo (k + 1) n + k) * invQPoch R (n + 1) ^ 2 * 2 *
      (1 - q ^ (n + 1))) * hr

/-- **The recursion.** `G_{m+1} = (2 - q^m) G_m - G_{m-1}` for both columns; here `m = k`. -/
theorem G_recursion (j k : ℕ) :
    G R j (k + 2) = (2 - q ^ k) * G R j (k + 1) - G R j k := by
  have key : ∀ M, ∑ n ∈ range (M + 1), term R j (k + 2) n
      - 2 * ∑ n ∈ range (M + 1), term R j (k + 1) n + ∑ n ∈ range (M + 1), term R j k n
        = -(q ^ k * ∑ n ∈ range M, term R j (k + 1) n) := by
    intro M
    rw [sum_range_succ', sum_range_succ', sum_range_succ', mul_sum, ← sum_neg_distrib,
      ← sum_congr rfl fun n _ => term_succ_diff R j k n, sum_add_distrib, sum_sub_distrib,
      ← mul_sum]
    linear_combination term_zero_diff R j k
  have trunc : ∀ k' M, X ^ M ∣ G R j k' - ∑ n ∈ range (M + 1), term R j k' n := by
    intro k' M
    rw [X_pow_dvd_iff]
    intro i hi
    rw [map_sub, coeff_G_eq_sum_of_le R j k' i (M + 1) (by omega), sub_self]
  ext i
  obtain ⟨a, ha⟩ := trunc (k + 2) (i + 2)
  obtain ⟨b, hb⟩ := trunc (k + 1) (i + 2)
  obtain ⟨c, hc⟩ := trunc k (i + 2)
  obtain ⟨d, hd⟩ := trunc (k + 1) (i + 1)
  have : X ^ (i + 1) ∣ G R j (k + 2) - ((2 - q ^ k) * G R j (k + 1) - G R j k) := by
    refine ⟨q * (a - 2 * b + c) + q ^ k * d, ?_⟩
    linear_combination ha - 2 * hb + hc + q ^ k * hd + key (i + 2)
  have h0 := X_pow_dvd_iff.mp this i (by omega)
  rwa [map_sub, sub_eq_zero] at h0

/-! ### The determinant -/

/-- The determinant of the rows `m = k - 1` and `m = k`. -/
noncomputable def casoratian (k : ℕ) : PowerSeries R :=
  G R 0 k * G R 1 (k + 1) - G R 1 k * G R 0 (k + 1)

lemma casoratian_succ (k : ℕ) : casoratian R (k + 1) = casoratian R k := by
  unfold casoratian
  rw [G_recursion R 0 k, G_recursion R 1 k]; ring

lemma casoratian_eq_zero_index (k : ℕ) : casoratian R k = casoratian R 0 := by
  induction k with
  | zero => rfl
  | succ k ih => rw [casoratian_succ, ih]

/-- Far out in `m`, only the zeroth term of `G` is left. -/
lemma pow_dvd_G_sub_term_zero (j k : ℕ) : q ^ k ∣ G R j k - term R j k 0 := by
  rw [X_pow_dvd_iff]
  intro i hi
  rw [map_sub, G, coeff_mk, sum_range_succ', map_add, add_sub_cancel_right, map_sum]
  refine sum_eq_zero fun n _ => ?_
  have hle : k ≤ expo k (n + 1) := by rw [expo_shift]; omega
  have : term R j k (n + 1) = q ^ expo k (n + 1) *
      ((-1) ^ (n + 1) * invQPoch R (n + 1) ^ 2 *
        (if j = 0 then 1 else weight1 R k (n + 1))) := by
    unfold term; ring
  rw [this, coeff_X_pow_mul', if_neg (by omega)]

lemma term_zero_left (k : ℕ) : term R 0 k 0 = 1 := by
  have h := qPoch_mul_invQPoch R 0
  simp only [qPoch, range_zero, prod_empty, one_mul] at h
  simp [term, expo, h]

lemma term_one_left (k : ℕ) : term R 1 k 0 = weight1 R k 0 := by
  have h := qPoch_mul_invQPoch R 0
  simp only [qPoch, range_zero, prod_empty, one_mul] at h
  simp [term, expo, h]

/-- **The determinant of two consecutive rows is `2`**, to all orders in `q`. -/
theorem casoratian_eq_two (k : ℕ) : casoratian R k = 2 := by
  have far : ∀ n, q ^ n ∣ casoratian R n - 2 := by
    intro n
    obtain ⟨a, ha⟩ := pow_dvd_G_sub_term_zero R 0 n
    obtain ⟨b, hb⟩ := pow_dvd_G_sub_term_zero R 1 n
    obtain ⟨c, hc⟩ := pow_dvd_G_sub_term_zero R 0 (n + 1)
    obtain ⟨d, hd⟩ := pow_dvd_G_sub_term_zero R 1 (n + 1)
    rw [term_zero_left] at ha hc
    rw [term_one_left] at hb hd
    have hw := weight1_succ_left R n 0
    refine ⟨a * G R 1 (n + 1) + q * d - b * G R 0 (n + 1) - weight1 R n 0 * (q * c), ?_⟩
    unfold casoratian
    linear_combination G R 1 (n + 1) * ha + hd - G R 0 (n + 1) * hb - weight1 R n 0 * hc + hw
  ext i
  have h := X_pow_dvd_iff.mp (far (i + 1)) i (by omega)
  rw [casoratian_eq_zero_index R (i + 1), ← casoratian_eq_zero_index R k, map_sub, sub_eq_zero] at h
  exact h

/-- The entries of `W_{-1}(q)`, as the ring-level `2 × 2` record of
`QCalculus.FigureEightRotated3DIndexConvention`. -/
noncomputable def wEntries : Mat2 (PowerSeries R) := ⟨G R 0 0, G R 1 0, G R 0 1, G R 1 1⟩

lemma wEntries_eq : wEntries R = ⟨W R 0 0, W R 0 1, W R 1 0, W R 1 1⟩ := rfl

/-- **`det W_{-1}(q) = 2` to all orders in `q`**, over any commutative ring. -/
theorem det_wEntries : (wEntries R).det = 2 := casoratian_eq_two R 0

/-! ### The halves `S^±` -/

/-- `(weight1 - 1)/2 = (m - 2 Σ d(i) qⁱ + Σ_{j ≤ n} (1 + q^j)/(1 - q^j))`, with `m = k - 1`. -/
noncomputable def halfWeight (k n : ℕ) : PowerSeries R :=
  C ((k : R) - 1) + PowerSeries.mk (fun i => if i = 0 then 0 else -2 * (i.divisors.card : R))
    + ∑ j ∈ range n, ratio R j

lemma weight1_eq (k n : ℕ) : weight1 R k n = 1 + 2 * halfWeight R k n := by
  have hE : E1 R = 1 + 2 * PowerSeries.mk
      (fun i => if i = 0 then 0 else -2 * (i.divisors.card : R)) := by
    ext i
    rw [map_add, show (2 : PowerSeries R) = C (2 : R) from (map_ofNat C 2).symm, coeff_C_mul,
      E1, coeff_mk, coeff_mk, coeff_one]
    split_ifs <;> ring
  unfold weight1 halfWeight
  rw [hE, map_mul, map_ofNat]; ring

/-- `H_m = (G¹_m - G⁰_m)/2`, with `m = k - 1`. -/
noncomputable def H (k : ℕ) : PowerSeries R :=
  PowerSeries.mk fun i => coeff i (∑ n ∈ range (i + 2), term R 0 k n * halfWeight R k n)

/-- `G¹ = G⁰ + 2H`. -/
theorem G_one_eq (k : ℕ) : G R 1 k = G R 0 k + 2 * H R k := by
  ext i
  rw [map_add, show (2 : PowerSeries R) = C (2 : R) from (map_ofNat C 2).symm, coeff_C_mul,
    H, G, G, coeff_mk, coeff_mk, coeff_mk, ← coeff_C_mul, ← map_add]
  congr 1
  rw [mul_sum, ← sum_add_distrib]
  refine sum_congr rfl fun n _ => ?_
  simp only [term, one_ne_zero, if_false, if_true, weight1_eq, map_ofNat]
  ring

/-- Half of the symmetric product `W J Wᵀ`, `J` the exchange of the two columns. -/
noncomputable def halfGram : Mat2 (PowerSeries R) :=
  ⟨G R 0 0 * G R 1 0, G R 0 0 * G R 0 1 + G R 0 0 * H R 1 + H R 0 * G R 0 1,
   G R 0 0 * G R 0 1 + G R 0 0 * H R 1 + H R 0 * G R 0 1, G R 0 1 * G R 1 1⟩

/-- `S⁺(q)`, with entries formal power series over any commutative ring. -/
noncomputable def stokesPlus : Mat2 (PowerSeries R) :=
  Mat2.mul (Mat2.mul ⟨0, 1, 1, 1⟩ (halfGram R)) ⟨0, -1, 1, 2⟩

/-- `S⁻(q)`, with entries formal power series over any commutative ring. -/
noncomputable def stokesMinus : Mat2 (PowerSeries R) :=
  Mat2.mul (Mat2.mul ⟨-1, -1, 0, 1⟩ (halfGram R)) ⟨1, 0, -2, 1⟩

/-- **Integrality of `S⁺`.** The cleared product `2 S⁺` of the sector matrices is twice a record
with entries in `R⟦q⟧`. -/
theorem two_smul_stokesPlus :
    (stokesPlus R).smul 2 = ggmClearedStokesPlus (wEntries R) := by
  simp only [stokesPlus, halfGram, wEntries, ggmClearedStokesPlus, Mat2.mul, Mat2.trp, Mat2.smul,
    G_one_eq]
  congr 1 <;> ring

/-- The cleared product `2 S⁻`, the factors of `twoStokesMinus` in the base file, for the ring-level
record. -/
def clearedStokesMinus {A : Type*} [CommRing A] (w : Mat2 A) : Mat2 A :=
  Mat2.mul (Mat2.mul (Mat2.mul (Mat2.mul ⟨-1, -1, 0, 1⟩ w) ⟨0, 1, 1, 0⟩) w.trp) ⟨1, 0, -2, 1⟩

/-- **Integrality of `S⁻`.** -/
theorem two_smul_stokesMinus :
    (stokesMinus R).smul 2 = clearedStokesMinus (wEntries R) := by
  simp only [stokesMinus, halfGram, wEntries, clearedStokesMinus, Mat2.mul, Mat2.trp, Mat2.smul,
    G_one_eq]
  congr 1 <;> ring

variable {R}

/-- The halved determinant `G⁰_{-1} H_0 - H_{-1} G⁰_0 = 1`, when `2` can be cancelled in `R`. -/
theorem halfCasoratian_eq_one (h2 : IsLeftRegular (2 : R)) :
    G R 0 0 * H R 1 - H R 0 * G R 0 1 = 1 := by
  have h := casoratian_eq_two R 0
  unfold casoratian at h
  rw [G_one_eq, G_one_eq] at h
  have h' : C (2 : R) * (G R 0 0 * H R 1 - H R 0 * G R 0 1) = C (2 : R) * 1 := by
    rw [map_ofNat]; linear_combination h
  ext i
  have hi := congrArg (coeff i) h'
  rw [coeff_C_mul, coeff_C_mul] at hi
  exact h2 hi

/-- **`det S⁺ = 1` to all orders in `q`**, e.g. over `ℤ`. The determinant of the half of `W J Wᵀ`
is minus the square of the halved determinant. -/
theorem det_stokesPlus (h2 : IsLeftRegular (2 : R)) : (stokesPlus R).det = 1 := by
  have h := halfCasoratian_eq_one h2
  simp only [stokesPlus, halfGram, Mat2.mul, Mat2.det, G_one_eq]
  linear_combination (G R 0 0 * H R 1 - H R 0 * G R 0 1 + 1) * h

/-- **`det S⁻ = 1` to all orders in `q`**, e.g. over `ℤ`. -/
theorem det_stokesMinus (h2 : IsLeftRegular (2 : R)) : (stokesMinus R).det = 1 := by
  have h := halfCasoratian_eq_one h2
  simp only [stokesMinus, halfGram, Mat2.mul, Mat2.det, G_one_eq]
  linear_combination (G R 0 0 * H R 1 - H R 0 * G R 0 1 + 1) * h

/-- **`(S⁺)ᵀ S⁻ = 1` to all orders in `q`**, e.g. over `ℤ`. The half `N` of `W J Wᵀ` is symmetric
with determinant `-1`, so `N ε N = -ε` for the antisymmetric unit `ε`, which is the product of the
two left factors. -/
theorem trp_stokesPlus_mul_stokesMinus (h2 : IsLeftRegular (2 : R)) :
    Mat2.mul (stokesPlus R).trp (stokesMinus R) = ⟨1, 0, 0, 1⟩ := by
  have h := halfCasoratian_eq_one h2
  have hN : (halfGram R).m00 * (halfGram R).m11 - (halfGram R).m01 * (halfGram R).m01 = -1 := by
    simp only [halfGram, G_one_eq]
    linear_combination (-(G R 0 0 * H R 1 - H R 0 * G R 0 1 + 1)) * h
  have hs : (halfGram R).m10 = (halfGram R).m01 := rfl
  simp only [stokesPlus, stokesMinus, Mat2.mul, Mat2.trp, hs]
  congr 1
  · linear_combination -hN
  · ring1
  · ring1
  · linear_combination -hN

variable (R)

/-- The constant terms of the entries of a record. -/
noncomputable def constantTerms (m : Mat2 (PowerSeries R)) : Mat2 R :=
  ⟨constantCoeff m.m00, constantCoeff m.m01, constantCoeff m.m10, constantCoeff m.m11⟩

lemma constantTerms_wEntries : constantTerms R (wEntries R) = ⟨0, -2, 1, 1⟩ := by
  have h := constantCoeff_W R
  have h00 := congrFun (congrFun h 0) 0
  have h01 := congrFun (congrFun h 0) 1
  have h10 := congrFun (congrFun h 1) 0
  have h11 := congrFun (congrFun h 1) 1
  simp only [constantTerms, wEntries]
  congr 1

lemma constantTerms_cleared : constantTerms R (ggmClearedStokesPlus (wEntries R)) = ⟨2, 6, 0, 2⟩ ∧
    constantTerms R (clearedStokesMinus (wEntries R)) = ⟨2, 0, -6, 2⟩ := by
  have h := constantTerms_wEntries R
  simp only [constantTerms, Mat2.mk.injEq] at h
  obtain ⟨h00, h01, h10, h11⟩ := h
  constructor <;>
    simp only [constantTerms, ggmClearedStokesPlus, clearedStokesMinus, Mat2.mul, Mat2.trp,
      map_add, map_mul, map_neg, map_zero, map_one, map_ofNat, h00, h01, h10, h11] <;>
    congr 1 <;> ring1

/-- **The Stokes matrices of `4₁`, to all orders in `q`.** The constant terms of `W_{-1}` and of
the products `2 S^±`; the determinant `2` of two consecutive rows, for every row index; the
products `2 S^±` are twice records of power series; and where `2` is not a zero divisor these
have determinant `1`, satisfy `(S⁺)ᵀ S⁻ = 1` and have the displayed constant terms. -/
theorem figureEight_stokes_all_orders :
    (constantTerms R (wEntries R) = ⟨0, -2, 1, 1⟩
        ∧ constantTerms R (ggmClearedStokesPlus (wEntries R)) = ⟨2, 6, 0, 2⟩
        ∧ constantTerms R (clearedStokesMinus (wEntries R)) = ⟨2, 0, -6, 2⟩)
      ∧ (∀ k, G R 0 k * G R 1 (k + 1) - G R 1 k * G R 0 (k + 1) = 2)
      ∧ ((stokesPlus R).smul 2 = ggmClearedStokesPlus (wEntries R)
        ∧ (stokesMinus R).smul 2 = clearedStokesMinus (wEntries R))
      ∧ (IsLeftRegular (2 : R) → (stokesPlus R).det = 1 ∧ (stokesMinus R).det = 1
        ∧ Mat2.mul (stokesPlus R).trp (stokesMinus R) = ⟨1, 0, 0, 1⟩
        ∧ constantTerms R (stokesPlus R) = ⟨1, 3, 0, 1⟩
        ∧ constantTerms R (stokesMinus R) = ⟨1, 0, -3, 1⟩) := by
  obtain ⟨hp, hm⟩ := constantTerms_cleared R
  refine ⟨⟨constantTerms_wEntries R, hp, hm⟩, casoratian_eq_two R,
    ⟨two_smul_stokesPlus R, two_smul_stokesMinus R⟩,
    fun h2 => ⟨det_stokesPlus h2, det_stokesMinus h2, trp_stokesPlus_mul_stokesMinus h2, ?_, ?_⟩⟩
  · rw [← two_smul_stokesPlus] at hp
    simp only [constantTerms, Mat2.smul, map_mul, map_ofNat, Mat2.mk.injEq] at hp ⊢
    obtain ⟨a, b, c, d⟩ := hp
    exact ⟨h2 (by linear_combination a), h2 (by linear_combination b),
      h2 (by linear_combination c), h2 (by linear_combination d)⟩
  · rw [← two_smul_stokesMinus] at hm
    simp only [constantTerms, Mat2.smul, map_mul, map_ofNat, Mat2.mk.injEq] at hm ⊢
    obtain ⟨a, b, c, d⟩ := hm
    exact ⟨h2 (by linear_combination a), h2 (by linear_combination b),
      h2 (by linear_combination c), h2 (by linear_combination d)⟩

end QCalculus.FigureEightStokesQSeries
