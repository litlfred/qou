/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.QDifferenceDuality
import QCalculus.FigureEightStokesDeterminant
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.IntervalCases

/-!
# The `q`-series of the knot `5₂` in an integral basis

The source attaches to `5₂` the series `H⁺_{k,m}` and `H⁻_{k,m}`, `k = 0, 1, 2`, whose formulas
contain the fractions `1/2`, `1/6` and `1/12`. This file replaces them by series that are defined
over any commutative ring. `QCalculus.FiveTwoStokesSource` gives the change of basis.

* `weight`: the polynomials `1`, `ν - 3E₁` and `½((ν - 3E₁)² - (ν - 3E₁) - 3E₂)`. The third is
  written without a division (`two_mul_weight_two`), by means of the series `T` with
  `2T = E₁² + E₁ + E₂` (`two_mul_T`).
* `y k μ`, `z k κ`: the series for `|q| < 1` and `|q| > 1`, with `m = μ - 1` and `m = κ - 1`.
* `y_recursion`, `z_recursion`: the `q`-difference equation of the source, for all three values
  of `k`. The reason is `weight_diff`: the third difference of the weights lowers the summation
  index by one.

-- Ref: [garoufalidis-gu-marino2023peacock]
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries Finset QDifferenceDuality
open QCalculus.FigureEightStokesQSeries (invQPoch invQPoch_succ_mul one_sub_mul_inv)

variable (R : Type*) [CommRing R]

local notation "q" => (PowerSeries.X : PowerSeries R)

/-- `1/(1 - q^{j+1})`. -/
noncomputable def geom (j : ℕ) : R⟦X⟧ := invOfUnit (1 - q ^ (j + 1)) 1

lemma geom_mul (j : ℕ) : geom R j * (1 - q ^ (j + 1)) = 1 := by
  rw [mul_comm]; exact one_sub_mul_inv R j

/-- `E₁^{(n)} = Σ_{s ≥ 1} q^{s(n+1)}/(1 - q^s)`. -/
noncomputable def E1 (n : ℕ) : R⟦X⟧ := qSum fun s => q ^ ((s + 1) * (n + 1)) * geom R s

/-- `E₂^{(n)} = Σ_{s ≥ 1} s q^{s(n+1)}/(1 - q^s)`. -/
noncomputable def E2 (n : ℕ) : R⟦X⟧ :=
  qSum fun s => ((s : R⟦X⟧) + 1) * (q ^ ((s + 1) * (n + 1)) * geom R s)

lemma adm_E1 (n : ℕ) : Admissible fun s => q ^ ((s + 1) * (n + 1)) * geom R s := fun s =>
  (pow_dvd_pow _ (by nlinarith [Nat.sub_le s 1])).mul_right _

lemma dvd_E1 (n : ℕ) : q ^ (n + 1) ∣ E1 R n :=
  dvd_qSum fun s => (pow_dvd_pow _ (by nlinarith)).mul_right _

lemma dvd_E2 (n : ℕ) : q ^ (n + 1) ∣ E2 R n :=
  dvd_qSum fun s => ((pow_dvd_pow _ (by nlinarith)).mul_right _).mul_left _

/-- `Σ_{s ≥ 1} q^{sj} = q^j/(1 - q^j)`, multiplied out. -/
lemma geom_sum (n : ℕ) :
    qSum (fun s => q ^ ((s + 1) * (n + 1))) = q ^ (n + 1) * geom R n := by
  have adm : Admissible fun s => q ^ ((s + 1) * (n + 1)) := fun s =>
    pow_dvd_pow _ (by nlinarith [Nat.sub_le s 1])
  have h := qSum_succ adm
  have h2 : (fun s => q ^ ((s + 1 + 1) * (n + 1))) =
      fun s => q ^ (n + 1) * q ^ ((s + 1) * (n + 1)) := by
    funext s; rw [← pow_add]; congr 1; ring
  rw [h2, qSum_mul_left adm] at h
  rw [show (0 + 1) * (n + 1) = n + 1 by ring] at h
  linear_combination geom R n * h -
    qSum (fun s => q ^ ((s + 1) * (n + 1))) * geom_mul R n

lemma geom_sum_sq (n : ℕ) :
    qSum (fun s => ((s : R⟦X⟧) + 1) * q ^ ((s + 1) * (n + 1))) =
      q ^ (n + 1) * geom R n ^ 2 := by
  have adm0 : Admissible fun s => q ^ ((s + 1) * (n + 1)) := fun s =>
    pow_dvd_pow _ (by nlinarith [Nat.sub_le s 1])
  have adm : Admissible fun s => ((s : R⟦X⟧) + 1) * q ^ ((s + 1) * (n + 1)) := fun s =>
    (adm0 s).mul_left _
  have h := qSum_succ adm
  have admz : Admissible fun _ => (0 : R⟦X⟧) := fun _ => dvd_zero _
  have h2 := qSum_relation (a := fun s => (((s + 1 : ℕ) : R⟦X⟧) + 1) * q ^ ((s + 1 + 1) * (n + 1)))
    (fun s => (pow_dvd_pow _ (by nlinarith [Nat.sub_le s 1])).mul_left _) adm adm0 admz admz
    (q ^ (n + 1)) (q ^ (n + 1)) 0 0 (fun s => by
      beta_reduce
      rw [show (s + 1 + 1) * (n + 1) = (n + 1) + (s + 1) * (n + 1) by ring, pow_add]
      push_cast; ring)
  rw [h2, geom_sum] at h
  simp only [Nat.cast_zero, zero_add, one_mul, zero_mul, add_zero] at h
  linear_combination geom R n * h -
    (qSum (fun s => ((s : R⟦X⟧) + 1) * q ^ ((s + 1) * (n + 1))) + q ^ (n + 1) * geom R n) *
      geom_mul R n

lemma tail_one_succ (n : ℕ) : E1 R n = E1 R (n + 1) + q ^ (n + 1) * geom R n := by
  have admz : Admissible fun _ => (0 : R⟦X⟧) := fun _ => dvd_zero _
  have h := qSum_relation (adm_E1 R n) (adm_E1 R (n + 1))
    (fun s => pow_dvd_pow _ (by nlinarith [Nat.sub_le s 1]) :
      Admissible fun s => q ^ ((s + 1) * (n + 1))) admz admz 1 1 0 0 (fun s => by
      rw [show (s + 1) * (n + 1 + 1) = (s + 1) * (n + 1) + (s + 1) by ring, pow_add]
      linear_combination q ^ ((s + 1) * (n + 1)) * geom_mul R s)
  rw [geom_sum] at h
  simpa [E1] using h

lemma tail_two_succ (n : ℕ) : E2 R n = E2 R (n + 1) + q ^ (n + 1) * geom R n ^ 2 := by
  have admz : Admissible fun _ => (0 : R⟦X⟧) := fun _ => dvd_zero _
  have h := qSum_relation (fun s => (adm_E1 R n s).mul_left ((s : R⟦X⟧) + 1))
    (fun s => (adm_E1 R (n + 1) s).mul_left ((s : R⟦X⟧) + 1))
    (fun s => (pow_dvd_pow _ (by nlinarith [Nat.sub_le s 1])).mul_left _ :
      Admissible fun s => ((s : R⟦X⟧) + 1) * q ^ ((s + 1) * (n + 1))) admz admz 1 1 0 0
    (fun s => by
      beta_reduce
      rw [show (s + 1) * (n + 1 + 1) = (s + 1) * (n + 1) + (s + 1) by ring, pow_add]
      linear_combination ((s : R⟦X⟧) + 1) * q ^ ((s + 1) * (n + 1)) * geom_mul R s)
  rw [geom_sum_sq] at h
  simpa [E2] using h

/-- The integral series `T_n = (E₁² + E₁ + E₂)/2`, defined without a division as
`Σ_{j > n} q^j/(1 - q^j) (E₁^{(j-1)} + 1)`. -/
noncomputable def T (n : ℕ) : R⟦X⟧ :=
  qSum fun j => q ^ (n + j + 1) * geom R (n + j) * (E1 R (n + j) + 1)

lemma half_tail_succ (n : ℕ) :
    T R n = q ^ (n + 1) * geom R n * (E1 R n + 1) + T R (n + 1) := by
  rw [T, qSum_succ fun j => ((pow_dvd_pow _ (by omega)).mul_right _).mul_right _]
  simp only [T, add_zero]
  congr 2
  funext j
  rw [show n + (j + 1) = n + 1 + j by ring]

lemma dvd_T (n : ℕ) : q ^ (n + 1) ∣ T R n :=
  dvd_qSum fun j => ((pow_dvd_pow _ (by omega)).mul_right _).mul_right _

/-- `2 T_n = E₁² + E₁ + E₂`. -/
lemma two_mul_T (n : ℕ) : 2 * T R n = E1 R n ^ 2 + E1 R n + E2 R n := by
  set D : ℕ → R⟦X⟧ := fun n => 2 * T R n - (E1 R n ^ 2 + E1 R n + E2 R n) with hD
  have step : ∀ n, D n = D (n + 1) := fun n => by
    simp only [hD]
    rw [half_tail_succ R n, tail_two_succ R n, tail_one_succ R n]
    linear_combination (-(q ^ (n + 1) * geom R n)) * geom_mul R n
  have const : ∀ m, D n = D (n + m) := fun m => by
    induction m with
    | zero => rfl
    | succ m ih => rw [ih, step, add_assoc]
  have hdvd : ∀ m, q ^ (m + 1) ∣ D m := fun m =>
    dvd_sub ((dvd_T R m).mul_left _) (dvd_add (dvd_add
      ((dvd_E1 R m).trans (dvd_pow_self _ two_ne_zero)) (dvd_E1 R m)) (dvd_E2 R m))
  have h0 : D n = 0 := by
    ext m
    rw [const m]
    simpa using X_pow_dvd_iff.1 (hdvd (n + m)) m (by omega)
  exact sub_eq_zero.1 h0

/-! ### The weights -/

/-- The three integral weights: `1`, `ν - 3E₁^{(n)}`, and the third, whose double is
`(ν - 3E₁)² - (ν - 3E₁) - 3E₂`. -/
noncomputable def weight (k n ν : ℕ) : R⟦X⟧ :=
  match k with
  | 0 => 1
  | 1 => ν - 3 * E1 R n
  | _ => (ν.choose 2 : ℕ) - 3 * ν * E1 R n + 6 * E1 R n ^ 2 + 3 * E1 R n - 3 * T R n

lemma two_mul_weight_two (n ν : ℕ) :
    2 * weight R 2 n ν = weight R 1 n ν ^ 2 - weight R 1 n ν - 3 * E2 R n := by
  have h : (2 : R⟦X⟧) * (ν.choose 2 : ℕ) = ν * ν - ν := by
    induction ν with
    | zero => simp
    | succ ν ih =>
      rw [Nat.choose_succ_succ' ν 1, Nat.choose_one_right]; push_cast; linear_combination ih
  simp only [weight]
  linear_combination h - 3 * two_mul_T R n

lemma choose_shift (ν : ℕ) : ((ν + 1).choose 2 : R⟦X⟧) = ν + ν.choose 2 := by
  rw [Nat.choose_succ_succ' ν 1, Nat.choose_one_right]; push_cast; ring

lemma choose_shift_two (ν : ℕ) : ((ν + 2).choose 2 : R⟦X⟧) = 2 * ν + 1 + ν.choose 2 := by
  rw [show ν + 2 = ν + 1 + 1 from rfl, choose_shift, choose_shift]; push_cast; ring

lemma choose_shift_three (ν : ℕ) : ((ν + 3).choose 2 : R⟦X⟧) = 3 * ν + 3 + ν.choose 2 := by
  rw [show ν + 3 = ν + 2 + 1 from rfl, choose_shift, choose_shift_two]; push_cast; ring

/-- The third difference of the weights: it lowers `n` by one. -/
lemma weight_diff (k n ν : ℕ) :
    weight R k (n + 1) ν - 3 * q ^ (n + 1) * weight R k (n + 1) (ν + 1) +
        3 * (q ^ (n + 1)) ^ 2 * weight R k (n + 1) (ν + 2) -
        (q ^ (n + 1)) ^ 3 * weight R k (n + 1) (ν + 3) =
      (1 - q ^ (n + 1)) ^ 3 * weight R k n ν := by
  have h := geom_mul R n
  rcases k with _ | _ | k
  · simp only [weight]; ring
  · simp only [weight]
    rw [tail_one_succ R n]
    push_cast
    generalize q ^ (n + 1) = Q at *
    linear_combination 3 * Q * (1 - Q) ^ 2 * h
  · simp only [weight]
    rw [choose_shift, choose_shift_two, choose_shift_three, half_tail_succ R n, tail_one_succ R n]
    push_cast
    generalize q ^ (n + 1) = Q at *
    generalize geom R n = u at *
    generalize E1 R (n + 1) = E
    generalize T R (n + 1) = T
    generalize (ν.choose 2 : R⟦X⟧) = c
    generalize (ν : R⟦X⟧) = m
    grind

lemma weight_diff_zero (k ν : ℕ) :
    weight R k 0 ν - 3 * weight R k 0 (ν + 1) + 3 * weight R k 0 (ν + 2) -
      weight R k 0 (ν + 3) = 0 := by
  rcases k with _ | _ | k
  · simp only [weight]; ring
  · simp only [weight]; push_cast; ring
  · simp only [weight]; rw [choose_shift, choose_shift_two, choose_shift_three]; push_cast; ring

/-! ### The six series -/

/-- The `n`-th term of `y^k_μ`, for `μ = m + 1`. -/
noncomputable def plusTerm (k μ n : ℕ) : R⟦X⟧ :=
  q ^ (n * n + n * μ) * invQPoch R n ^ 3 * weight R k n (2 * n + μ)

/-- The `n`-th term of `z^k_κ`, for `κ = m + 1`. -/
noncomputable def minusTerm (k κ n : ℕ) : R⟦X⟧ :=
  (-1) ^ n * q ^ (n * (n - 1) / 2 + n * κ) * invQPoch R n ^ 3 * weight R k n (n + κ)

/-- The `q`-series on the side `|q| < 1`, in the integral basis. -/
noncomputable def y (k μ : ℕ) : R⟦X⟧ := qSum (plusTerm R k μ)

/-- The `q`-series on the side `|q| > 1`, in the integral basis. -/
noncomputable def z (k κ : ℕ) : R⟦X⟧ := qSum (minusTerm R k κ)

lemma tri_succ (n : ℕ) : (n + 1) * (n + 1 - 1) / 2 = n * (n - 1) / 2 + n := by
  rcases n with _ | n
  · rfl
  · simp only [Nat.add_sub_cancel]
    rw [show (n + 1 + 1) * (n + 1) = (n + 1) * n + (n + 1) * 2 by ring,
      Nat.add_mul_div_right _ _ (by norm_num)]

lemma le_tri (n : ℕ) : n - 1 ≤ n * (n - 1) / 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [tri_succ]; omega

lemma adm_plus (k μ : ℕ) : Admissible (plusTerm R k μ) := fun n =>
  ((pow_dvd_pow _ (by nlinarith [Nat.sub_le n 1, Nat.le_mul_self n])).mul_right _).mul_right _

lemma adm_minus (k κ : ℕ) : Admissible (minusTerm R k κ) := fun n =>
  (((pow_dvd_pow _ (by have := le_tri n; omega)).mul_left _).mul_right _).mul_right _

lemma admissible_shift {f : ℕ → R⟦X⟧} (hf : Admissible f) : Admissible fun n => f (n + 1) :=
  fun n => (pow_dvd_pow _ (by omega)).trans (hf (n + 1))

lemma invQPoch_cube (n : ℕ) :
    invQPoch R (n + 1) ^ 3 * (1 - q ^ (n + 1)) ^ 3 = invQPoch R n ^ 3 := by
  rw [← mul_pow, invQPoch_succ_mul]

/-- `y_{μ+3} = y_μ - 3 y_{μ+1} + (3 - q^{μ+1}) y_{μ+2}`: equation (52qdiffp) of the source. -/
theorem y_recursion (k μ : ℕ) :
    y R k (μ + 3) = y R k μ - 3 * y R k (μ + 1) + (3 - q ^ (μ + 1)) * y R k (μ + 2) := by
  have h := qSum_relation (admissible_shift R (adm_plus R k (μ + 3)))
    (admissible_shift R (adm_plus R k μ)) (admissible_shift R (adm_plus R k (μ + 1)))
    (admissible_shift R (adm_plus R k (μ + 2))) (adm_plus R k (μ + 2)) 1 (-3) 3 (-q ^ (μ + 1))
    (fun n => by
      have hw := weight_diff R k n (2 * (n + 1) + μ)
      have hp := invQPoch_cube R n
      simp only [plusTerm]
      rw [show (n + 1) * (n + 1) + (n + 1) * (μ + 3) =
            (μ + 1) + (n * n + n * (μ + 2)) + 3 * (n + 1) by ring,
        show (n + 1) * (n + 1) + (n + 1) * (μ + 2) =
            (μ + 1) + (n * n + n * (μ + 2)) + 2 * (n + 1) by ring,
        show (n + 1) * (n + 1) + (n + 1) * (μ + 1) =
            (μ + 1) + (n * n + n * (μ + 2)) + (n + 1) by ring,
        show (n + 1) * (n + 1) + (n + 1) * μ = (μ + 1) + (n * n + n * (μ + 2)) by ring,
        show 2 * n + (μ + 2) = 2 * (n + 1) + μ by ring,
        pow_add _ _ (3 * (n + 1)), pow_add _ _ (2 * (n + 1)), pow_add _ _ (n + 1),
        pow_add _ (μ + 1) (n * n + n * (μ + 2)), mul_comm 3 (n + 1), mul_comm 2 (n + 1),
        pow_mul _ (n + 1) 3, pow_mul _ (n + 1) 2]
      simp only [← add_assoc] at hw ⊢
      rw [mul_comm (n + 1) 2] at *
      linear_combination (-(q ^ (μ + 1) * q ^ (n * n + n * (μ + 2)) * invQPoch R (n + 1) ^ 3)) * hw
        - q ^ (μ + 1) * q ^ (n * n + n * (μ + 2)) * weight R k n (2 * (n + 1) + μ) * hp)
  have h0 := weight_diff_zero R k μ
  have e : ∀ j, y R k j = weight R k 0 j * invQPoch R 0 ^ 3 +
      qSum fun n => plusTerm R k j (n + 1) := fun j => by
    rw [y, qSum_succ (adm_plus R k j)]; simp only [plusTerm]; simp [mul_comm]
  have e2 : qSum (plusTerm R k (μ + 2)) = y R k (μ + 2) := rfl
  rw [e2] at h
  linear_combination e (μ + 3) - e μ + 3 * e (μ + 1) - 3 * e (μ + 2) + h - invQPoch R 0 ^ 3 * h0

/-- `z_{κ+3} = z_κ - (3 - q^κ) z_{κ+1} + 3 z_{κ+2}`: the equation with `q` inverted. -/
theorem z_recursion (k κ : ℕ) :
    z R k (κ + 3) = z R k κ - (3 - q ^ κ) * z R k (κ + 1) + 3 * z R k (κ + 2) := by
  have h := qSum_relation (admissible_shift R (adm_minus R k (κ + 3)))
    (admissible_shift R (adm_minus R k κ)) (admissible_shift R (adm_minus R k (κ + 1)))
    (admissible_shift R (adm_minus R k (κ + 2))) (adm_minus R k (κ + 1)) 1 (-3) 3 (q ^ κ)
    (fun n => by
      have hw := weight_diff R k n (n + 1 + κ)
      have hp := invQPoch_cube R n
      simp only [minusTerm]
      rw [tri_succ]
      generalize n * (n - 1) / 2 = t
      rw [show t + n + (n + 1) * (κ + 3) = κ + (t + n * (κ + 1)) + 3 * (n + 1) by ring,
        show t + n + (n + 1) * (κ + 2) = κ + (t + n * (κ + 1)) + 2 * (n + 1) by ring,
        show t + n + (n + 1) * (κ + 1) = κ + (t + n * (κ + 1)) + (n + 1) by ring,
        show t + n + (n + 1) * κ = κ + (t + n * (κ + 1)) by ring,
        show n + (κ + 1) = n + 1 + κ by ring,
        pow_add _ _ (3 * (n + 1)), pow_add _ _ (2 * (n + 1)), pow_add _ _ (n + 1),
        pow_add _ κ (t + n * (κ + 1)), mul_comm 3 (n + 1), mul_comm 2 (n + 1),
        pow_mul _ (n + 1) 3, pow_mul _ (n + 1) 2, pow_succ (-1 : R⟦X⟧) n]
      simp only [← add_assoc] at hw ⊢
      linear_combination ((-1) ^ n * q ^ κ * q ^ (t + n * (κ + 1)) * invQPoch R (n + 1) ^ 3) * hw
        + (-1) ^ n * q ^ κ * q ^ (t + n * (κ + 1)) * weight R k n (n + 1 + κ) * hp)
  have h0 := weight_diff_zero R k κ
  have e : ∀ j, z R k j = weight R k 0 j * invQPoch R 0 ^ 3 +
      qSum fun n => minusTerm R k j (n + 1) := fun j => by
    rw [z, qSum_succ (adm_minus R k j)]; simp only [minusTerm]; simp [mul_comm]
  have e2 : qSum (minusTerm R k (κ + 1)) = z R k (κ + 1) := rfl
  rw [e2] at h
  linear_combination e (κ + 3) - e κ + 3 * e (κ + 1) - 3 * e (κ + 2) + h - invQPoch R 0 ^ 3 * h0

end QCalculus.FiveTwoStokesQSeries
