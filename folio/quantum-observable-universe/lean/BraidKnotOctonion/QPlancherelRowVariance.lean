import BraidKnotOctonion.QPlancherelLetterCounts

/-!
# Linear combinations of the rows

Write `pᵢ = (1 - q) qⁱ`. For `t₀, …, t_{k-1}` the combination `∑ᵢ tᵢ (λᵢ - n pᵢ)` of the rows of the
insertion shape of a word differs from `∑_j u(w_j)`, `u(a) = t_a - ∑ pᵢ tᵢ`, by at most
`∑ |tᵢ|` times the defect (`abs_rowDev_sub_le`). With the letters `≥ k` merged into one letter of
weight `q^k`, `u` has mean zero and variance `∑ pᵢ tᵢ² - (∑ pᵢ tᵢ)²`.
-/

set_option autoImplicit false

open Finset QOU.Mathlib Schensted

namespace QOU.QPlancherelProcess

variable {R : Type*} [CommRing R]
variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A]

/-- `∑_{i < k} tᵢ (λᵢ - n (1 - q) qⁱ)`. -/
noncomputable def rowDev (q : R) (k : ℕ) (t : ℕ → R) {n : ℕ} (μ : Level n) : R :=
  ∑ i ∈ range k, t i * ((μ.1.rowLen i : R) - n * letterWeight q i)

/-- `∑_{i < k} pᵢ tᵢ² - (∑_{i < k} pᵢ tᵢ)²`, `pᵢ = (1 - q) qⁱ`. -/
def rowVar (q : R) (k : ℕ) (t : ℕ → R) : R :=
  ∑ i ∈ range k, letterWeight q i * t i ^ 2 - (∑ i ∈ range k, letterWeight q i * t i) ^ 2

/-- The centred weight of a letter: `t_a - ∑ pᵢ tᵢ`, with `t_a = 0` for `a ≥ k`. -/
def centred (q : R) (k : ℕ) (t : ℕ → R) (a : ℕ) : R :=
  (if a < k then t a else 0) - ∑ i ∈ range k, letterWeight q i * t i

/-- The weights of the letters below `k`, and of all others together. -/
def merged (q : R) (k : ℕ) (a : ℕ) : R := if a < k then letterWeight q a else q ^ k

theorem sum_range_letterWeight (q : R) (k : ℕ) :
    ∑ a ∈ range k, letterWeight q a = 1 - q ^ k := by
  rw [← sum_letterWeight, Fin.sum_univ_eq_sum_range]

theorem sum_merged_mul (q : R) (k : ℕ) (F : ℕ → R) :
    ∑ a ∈ range (k + 1), merged q k a * F a =
      ∑ a ∈ range k, letterWeight q a * F a + q ^ k * F k := by
  rw [sum_range_succ, merged, if_neg (lt_irrefl k)]
  exact congrArg (· + _) (sum_congr rfl fun a ha => by rw [merged, if_pos (mem_range.mp ha)])

theorem sum_merged (q : R) (k : ℕ) : ∑ a ∈ range (k + 1), merged q k a = 1 := by
  have h := sum_merged_mul q k fun _ => 1
  simp only [mul_one] at h
  rw [h, sum_range_letterWeight, sub_add_cancel]

theorem sum_merged_centred (q : R) (k : ℕ) (t : ℕ → R) :
    ∑ a ∈ range (k + 1), merged q k a * centred q k t a = 0 := by
  have h : ∑ a ∈ range k, letterWeight q a * centred q k t a = ∑ a ∈ range k,
      (letterWeight q a * t a - letterWeight q a * ∑ i ∈ range k, letterWeight q i * t i) :=
    sum_congr rfl fun a ha => by rw [centred, if_pos (mem_range.mp ha), mul_sub]
  rw [sum_merged_mul, h, sum_sub_distrib, ← sum_mul, sum_range_letterWeight, centred,
    if_neg (lt_irrefl k)]
  ring

theorem sum_merged_centred_sq (q : R) (k : ℕ) (t : ℕ → R) :
    ∑ a ∈ range (k + 1), merged q k a * centred q k t a ^ 2 = rowVar q k t := by
  rw [sum_merged_mul, rowVar, centred, if_neg (lt_irrefl k)]
  have h : ∑ a ∈ range k, letterWeight q a * centred q k t a ^ 2 = ∑ a ∈ range k,
      (letterWeight q a * t a ^ 2 -
        letterWeight q a * t a * (2 * ∑ i ∈ range k, letterWeight q i * t i) +
        letterWeight q a * (∑ i ∈ range k, letterWeight q i * t i) ^ 2) :=
    sum_congr rfl fun a ha => by rw [centred, if_pos (mem_range.mp ha)]; ring
  rw [h, sum_add_distrib, sum_sub_distrib, ← sum_mul, ← sum_mul, sum_range_letterWeight]
  ring

theorem merged_nonneg {q : A} (h0 : 0 < q) (h1 : q < 1) (k a : ℕ) : 0 ≤ merged q k a := by
  rw [merged]
  split_ifs
  exacts [letterWeight_nonneg h0 h1 a, pow_nonneg h0.le k]

theorem rowVar_nonneg {q : A} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → A) :
    0 ≤ rowVar q k t := by
  rw [← sum_merged_centred_sq]
  exact sum_nonneg fun a _ => mul_nonneg (merged_nonneg h0 h1 k a) (sq_nonneg _)

/-- The sum of the centred weights of the letters of a word. -/
theorem sum_centred (q : R) (k : ℕ) (t : ℕ → R) {n m : ℕ} (w : Fin n → Fin m) :
    ∑ j, centred q k t (w j) =
      ∑ i ∈ range k, t i * (((letters w).count i : R) - n * letterWeight q i) := by
  have h : ∑ j, (if (w j : ℕ) < k then t (w j) else 0) =
      ∑ i ∈ range k, t i * ((letters w).count i : R) := by
    simp only [count_letters, Nat.cast_sum, mul_sum]
    rw [sum_comm]
    refine sum_congr rfl fun j _ => ?_
    simp only [Nat.cast_ite, Nat.cast_one, Nat.cast_zero, mul_ite, mul_one, mul_zero]
    rw [sum_ite_eq]
    simp only [mem_range]
  simp only [centred]
  rw [sum_sub_distrib, h, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  simp only [mul_sub, sum_sub_distrib]
  rw [mul_sum]
  exact congrArg _ (sum_congr rfl fun i _ => by ring)

theorem abs_rowDev_sub_le (q : A) (k : ℕ) (t : ℕ → A) {n m : ℕ} (w : Fin n → Fin m) :
    |rowDev q k t (wordShape w) - ∑ j, centred q k t (w j)| ≤
      (∑ i ∈ range k, |t i|) * defect A w := by
  rw [sum_centred, rowDev, ← sum_sub_distrib, sum_mul]
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun i _ => ?_)
  rw [← mul_sub, sub_sub_sub_cancel_right, abs_mul]
  exact mul_le_mul_of_nonneg_left (abs_rowLen_sub_count_le_defect w i) (abs_nonneg _)

end QOU.QPlancherelProcess
