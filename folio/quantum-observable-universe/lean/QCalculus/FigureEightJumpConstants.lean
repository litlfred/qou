/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic.LinearCombination
import QCalculus.FigureEightJumpSeries

/-!
# The first Borel Stokes constants of `4₁`

`1 − 1/S⁺₁₁ = −8q − 73q² − 638q³ − …` and `−S⁺₂₁/S⁺₁₁ = 9q + 75q² + 642q³ + …`, over any commutative ring.

*How.* A power series is replaced by its first four coefficients. Products, sums and inverses of power series are
computed on these quadruples, and only the terms `n ≤ 3` of the sums `G⁰`, `G¹` contribute.
-/

namespace QCalculus.FigureEightStokesQSeries

open PowerSeries Finset
open QCalculus.FigureEightRotated3DIndexConvention

variable {R : Type*} [CommRing R]

/-- The first four coefficients. -/
noncomputable def four (f : PowerSeries R) : R × R × R × R := (coeff 0 f, coeff 1 f, coeff 2 f, coeff 3 f)

/-- The product of quadruples, cut off at `q⁴`. -/
def mul4 (x y : R × R × R × R) : R × R × R × R :=
  (x.1 * y.1, x.1 * y.2.1 + x.2.1 * y.1, x.1 * y.2.2.1 + x.2.1 * y.2.1 + x.2.2.1 * y.1,
    x.1 * y.2.2.2 + x.2.1 * y.2.2.1 + x.2.2.1 * y.2.1 + x.2.2.2 * y.1)

lemma four_mul (f g : PowerSeries R) : four (f * g) = mul4 (four f) (four g) := by
  simp only [four, mul4, coeff_mul, Nat.sum_antidiagonal_eq_sum_range_succ_mk, sum_range_succ, sum_range_zero,
    zero_add, Nat.sub_zero, Nat.sub_self, Prod.mk.injEq, true_and, Nat.reduceSub]

lemma four_add (f g : PowerSeries R) : four (f + g) = four f + four g := by simp [four]

lemma four_one : four (1 : PowerSeries R) = (1, 0, 0, 0) := by simp [four, coeff_one]

lemma four_X_pow (m : ℕ) : four ((X : PowerSeries R) ^ m) =
    (if 0 = m then 1 else 0, if 1 = m then 1 else 0, if 2 = m then 1 else 0, if 3 = m then 1 else 0) := by
  simp only [four, coeff_X_pow]

/-- The inverse of a quadruple with leading entry `1`. -/
lemma four_inv {f g : PowerSeries R} (h : f * g = 1) {a b c : R} (hf : four f = (1, a, b, c)) :
    four g = (1, -a, a ^ 2 - b, -c + 2 * (a * b) - a ^ 3) := by
  have e := congrArg four h
  rw [four_mul, four_one, hf] at e
  generalize four g = v at e ⊢
  obtain ⟨w, x, y, z⟩ := v
  simp only [mul4, Prod.mk.injEq, one_mul] at e ⊢
  obtain ⟨e0, e1, e2, e3⟩ := e
  refine ⟨e0, ?_, ?_, ?_⟩
  · linear_combination e1 - a * e0
  · linear_combination e2 - a * e1 + (a ^ 2 - b) * e0
  · linear_combination e3 - a * e2 + (a ^ 2 - b) * e1 + (-c + 2 * (a * b) - a ^ 3) * e0

variable (R)

lemma four_one_sub : four (1 - (X : PowerSeries R) ^ (0 + 1)) = (1, -1, 0, 0) ∧
    four (1 - (X : PowerSeries R) ^ (1 + 1)) = (1, 0, -1, 0) ∧
    four (1 - (X : PowerSeries R) ^ (2 + 1)) = (1, 0, 0, -1) := by
  refine ⟨?_, ?_, ?_⟩ <;> simp only [four, map_sub, coeff_one, coeff_X_pow] <;> norm_num

lemma four_ratio : four (ratio R 0) = (1, 2, 2, 2) ∧ four (ratio R 1) = (1, 0, 2, 0) ∧
    four (ratio R 2) = (1, 0, 0, 2) := by
  obtain ⟨s0, s1, s2⟩ := four_one_sub R
  refine ⟨?_, ?_, ?_⟩
  · rw [ratio, four_mul, four_add, four_one, four_X_pow, four_inv (one_sub_mul_inv R 0) s0]
    simp [mul4]; norm_num
  · rw [ratio, four_mul, four_add, four_one, four_X_pow, four_inv (one_sub_mul_inv R 1) s1]
    simp [mul4]; norm_num
  · rw [ratio, four_mul, four_add, four_one, four_X_pow, four_inv (one_sub_mul_inv R 2) s2]
    simp [mul4]; norm_num

lemma four_invQPoch : four (invQPoch R 0) = (1, 0, 0, 0) ∧ four (invQPoch R 1) = (1, 1, 1, 1) ∧
    four (invQPoch R 2) = (1, 1, 2, 2) ∧ four (invQPoch R 3) = (1, 1, 2, 3) := by
  have h0 : invQPoch R 0 = 1 := by have h := qPoch_mul_invQPoch R 0; rwa [qPoch, prod_range_zero, one_mul] at h
  have q1 : four (qPoch R 1) = (1, -1, 0, 0) := by
    rw [qPoch, prod_range_one, (four_one_sub R).1]
  have q2 : four (qPoch R 2) = (1, -1, -1, 1) := by
    rw [qPoch, prod_range_succ, ← qPoch, four_mul, q1, (four_one_sub R).2.1]; simp [mul4]
  have q3 : four (qPoch R 3) = (1, -1, -1, 0) := by
    rw [qPoch, prod_range_succ, ← qPoch, four_mul, q2, (four_one_sub R).2.2]; simp [mul4]
  refine ⟨by rw [h0, four_one], ?_, ?_, ?_⟩
  · rw [four_inv (qPoch_mul_invQPoch R 1) q1]; norm_num
  · rw [four_inv (qPoch_mul_invQPoch R 2) q2]; norm_num
  · rw [four_inv (qPoch_mul_invQPoch R 3) q3]; norm_num

/-- `halfWeight` without the sum. -/
lemma four_halfWeight (k n : ℕ) : four (halfWeight R k n) =
    ((k : R) - 1, -2, -4, -4) + ∑ j ∈ range n, four (ratio R j) := by
  have s : ∀ n, four (∑ j ∈ range n, ratio R j) = ∑ j ∈ range n, four (ratio R j) := fun n => by
    induction n with
    | zero => simp [four]
    | succ n ih => rw [sum_range_succ, sum_range_succ, four_add, ih]
  rw [halfWeight, four_add, four_add, s]
  congr 1
  have d1 : (Nat.divisors 1).card = 1 := by decide
  have d2 : (Nat.divisors 2).card = 2 := by decide
  have d3 : (Nat.divisors 3).card = 2 := by decide
  simp only [four, coeff_C, coeff_mk, d1, d2, d3]
  simp
  norm_num

lemma four_term (k n : ℕ) : four (term R 0 k n) =
    mul4 (mul4 ((-1) ^ n, 0, 0, 0) (four (X ^ expo k n))) (mul4 (four (invQPoch R n)) (four (invQPoch R n))) := by
  have e : four ((-1 : PowerSeries R) ^ n) = ((-1) ^ n, 0, 0, 0) := by
    have : (-1 : PowerSeries R) ^ n = C ((-1) ^ n) := by simp
    rw [this]; simp only [four, coeff_C]; simp
  rw [term, if_pos rfl, mul_one, four_mul, four_mul, e, pow_two, four_mul]

/-- Only the terms `n ≤ 3` contribute to the first four coefficients. -/
lemma four_sum (k : ℕ) (w : ℕ → PowerSeries R) (T : PowerSeries R)
    (hT : ∀ i, coeff i T = coeff i (∑ n ∈ range (i + 2), term R 0 k n * w n)) :
    four T = ∑ n ∈ range 4, mul4 (four (term R 0 k n)) (four (w n)) := by
  have z : ∀ i n, i < expo k n → coeff i (term R 0 k n * w n) = 0 := fun i n h => by
    have : term R 0 k n * w n = X ^ expo k n * ((-1) ^ n * invQPoch R n ^ 2 * w n) := by
      rw [term, if_pos rfl]; ring
    rw [this, coeff_X_pow_mul', if_neg (by omega)]
  have big : ∀ i n, i + 2 ≤ n → coeff i (term R 0 k n * w n) = 0 := fun i n h =>
    z i n (by have := le_expo k n; omega)
  have c4 : ∀ i, i ≤ 3 → coeff i (term R 0 k 4 * w 4) = 0 := fun i h => z i 4 (by simp [expo]; omega)
  have s : ∀ i ≤ 3, coeff i T = ∑ n ∈ range 4, coeff i (term R 0 k n * w n) := fun i hi => by
    rw [hT, map_sum]
    rcases Nat.lt_or_ge i 3 with h | h
    · refine sum_subset (range_subset_range.2 (by omega)) fun n _ hn => big i n (by simpa using hn)
    · obtain rfl : i = 3 := by omega
      rw [sum_range_succ, c4 3 le_rfl, add_zero]
  simp only [← four_mul]
  have f : ∀ m, ∑ n ∈ range m, four (term R 0 k n * w n) = (∑ n ∈ range m, coeff 0 (term R 0 k n * w n),
      ∑ n ∈ range m, coeff 1 (term R 0 k n * w n), ∑ n ∈ range m, coeff 2 (term R 0 k n * w n),
      ∑ n ∈ range m, coeff 3 (term R 0 k n * w n)) := fun m => by
    induction m with
    | zero => rfl
    | succ m ih => simp only [sum_range_succ, ih]; rfl
  rw [f, four, s 0 (by norm_num), s 1 (by norm_num), s 2 (by norm_num), s 3 le_rfl]

/-- The first four coefficients of `G⁰` and `H` in the rows `m = −1` and `m = 0`. -/
lemma four_G_H : four (G R 0 0) = (0, -1, -1, 0) ∧ four (G R 0 1) = (1, -1, -2, -2) ∧
    four (H R 0) = (-1, -1, 0, 5) ∧ four (H R 1) = (0, -3, -6, -3) := by
  obtain ⟨i0, i1, i2, i3⟩ := four_invQPoch R
  obtain ⟨r0, r1, r2⟩ := four_ratio R
  have g : ∀ k, four (G R 0 k) = ∑ n ∈ range 4, mul4 (four (term R 0 k n)) (four (1 : PowerSeries R)) := fun k =>
    four_sum R k (fun _ => 1) _ fun i => by simp only [G, coeff_mk, mul_one]
  have h : ∀ k, four (H R k) = ∑ n ∈ range 4, mul4 (four (term R 0 k n)) (four (halfWeight R k n)) := fun k =>
    four_sum R k (halfWeight R k) _ fun i => by simp only [H, coeff_mk]
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals
    simp only [g, h, sum_range_succ, sum_range_zero, four_one, four_term, four_halfWeight, four_X_pow, expo, i0, i1, i2,
      i3, r0, r1, r2]
    simp [mul4]
    norm_num

/-- **The first Stokes constants**: `1 − 1/S⁺₁₁ = −8q − 73q² − 638q³ − …` and
`−S⁺₂₁/S⁺₁₁ = 9q + 75q² + 642q³ + …`. -/
theorem four_jumps : four (diagJump R) = (0, -8, -73, -638) ∧ four (offJump R) = (0, 9, 75, 642) := by
  obtain ⟨g0, g1, h0, h1⟩ := four_G_H R
  have two : ∀ f : PowerSeries R, four (2 * f) = four f + four f := fun f => by rw [two_mul, four_add]
  have neg : ∀ f : PowerSeries R, four (-f) = -four f := fun f => by simp [four]
  have a : four (stokesPlus R).m00 = (1, -8, -9, 18) := by
    rw [stokesPlus_a, G_one_eq, four_mul, four_add, two, g1, h1]
    simp [mul4]; norm_num
  have c : four (stokesPlus R).m10 = (0, -9, -3, 39) := by
    have e : (stokesPlus R).m10 = G R 0 0 * G R 0 1 + G R 0 0 * H R 1 + H R 0 * G R 0 1 +
        G R 0 1 * (G R 0 1 + 2 * H R 1) := by
      simp only [stokesPlus, halfGram, Mat2.mul, G_one_eq]; ring
    rw [e, four_add, four_add, four_add, four_mul, four_mul, four_mul, four_mul, four_add, two, g0, g1, h0, h1]
    simp [mul4]; norm_num
  have i := four_inv (stokesPlus_a_mul_invDiag R) a
  constructor
  · rw [diagJump, sub_eq_add_neg, four_add, neg, four_one, i]
    simp; norm_num
  · rw [offJump, four_mul, neg, c, i]
    simp [mul4]; norm_num

end QCalculus.FigureEightStokesQSeries
