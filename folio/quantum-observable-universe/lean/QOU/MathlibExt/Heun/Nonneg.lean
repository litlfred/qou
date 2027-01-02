import QOU.MathlibExt.Heun.LatticeSquares

/-!
# The Heun functions of the cubic lattices have nonnegative coefficients

So each coefficient is at most the coefficient of the square, that is, at most the probability of
return (`heunCoeff_le_sq`). This gives convergence in the unit disc without any estimate of growth.
-/

namespace Heun

open PowerSeries Finset

theorem rec_rat {a : ℚ} (ha : a ≠ 0) (q α β δ : ℚ) (n : ℕ) :
    a * ((n + 2) * (n + 1 + 1)) * heunCoeff a q α β 1 δ (n + 2)
      = mid a q α β 1 δ (n + 1) * heunCoeff a q α β 1 δ (n + 1) - (n + α) * (n + β) * heunCoeff a q α β 1 δ n := by
  have h := (isHeun_iff.1 (isHeun_rat ha q α β δ)).2 n
  simpa only [heunSeries, coeff_mk] using h

theorem coeff_one_rat {a : ℚ} (q α β δ : ℚ) : heunCoeff a q α β 1 δ 1 = a⁻¹ * q := by
  rw [heunCoeff, Ring.inverse_eq_inv', mul_one]

/-- A three-term recurrence `A f(n+2) = M f(n+1) − B f(n)` with `B f(n) ≤ K f(n+1)` at the start and
`B(n+1) A(n) ≤ K(n+1) (M(n) − K(n))` has nonnegative terms. -/
theorem nonneg_of_ratio {f A M B K : ℕ → ℚ} (h : ∀ n, A n * f (n + 2) = M n * f (n + 1) - B n * f n) (h0 : 0 ≤ f 0)
    (hA : ∀ n, 0 < A n) (hB : ∀ n, 0 ≤ B n) (hK : ∀ n, 0 < K n) (h1 : B 0 * f 0 ≤ K 0 * f 1)
    (hs : ∀ n, B (n + 1) * A n ≤ K (n + 1) * (M n - K n)) (n : ℕ) : 0 ≤ f n := by
  suffices H : ∀ n, 0 ≤ f n ∧ B n * f n ≤ K n * f (n + 1) from (H n).1
  intro n
  induction n with
  | zero => exact ⟨h0, h1⟩
  | succ n ih =>
    have p : 0 ≤ f (n + 1) := nonneg_of_mul_nonneg_right ((mul_nonneg (hB n) ih.1).trans ih.2) (hK n)
    refine ⟨p, le_of_mul_le_mul_right ?_ (hA n)⟩
    have e1 := mul_le_mul_of_nonneg_right (hs n) p
    have e2 := mul_le_mul_of_nonneg_left ih.2 (hK (n + 1)).le
    have e3 := congrArg (K (n + 1) * ·) (h n); try dsimp only at e3
    linarith

theorem nonneg_sc (n : ℕ) : 0 ≤ heunCoeff (9 : ℚ) (3 / 4) (1 / 4) (3 / 4) 1 (1 / 2) n := by
  refine nonneg_of_ratio (A := fun n => 9 * ((n + 2) * (n + 1 + 1))) (M := fun n => mid 9 (3 / 4) (1 / 4) (3 / 4) 1 (1 / 2) (n + 1))
    (B := fun n => (n + 1 / 4) * (n + 3 / 4)) (K := fun n => 3 * (n + 1) ^ 2) (rec_rat (by norm_num) _ _ _ _) ?_
    (fun n => by positivity) (fun n => by positivity) (fun n => by positivity) ?_ (fun n => ?_) n
  · simp [heunCoeff]
  · rw [coeff_one_rat]; simp only [heunCoeff]; norm_num
  · dsimp only [mid]; push_cast
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    nlinarith [mul_nonneg hn hn, mul_nonneg hn (mul_nonneg hn hn), mul_nonneg (mul_nonneg hn hn) (mul_nonneg hn hn)]

theorem nonneg_diamond (n : ℕ) : 0 ≤ heunCoeff (4 : ℚ) (1 / 2) (1 / 2) (1 / 2) 1 (1 / 2) n := by
  refine nonneg_of_ratio (A := fun n => 4 * ((n + 2) * (n + 1 + 1))) (M := fun n => mid 4 (1 / 2) (1 / 2) (1 / 2) 1 (1 / 2) (n + 1))
    (B := fun n => (n + 1 / 2) * (n + 1 / 2)) (K := fun n => 2 * (n + 1) ^ 2) (rec_rat (by norm_num) _ _ _ _) ?_
    (fun n => by positivity) (fun n => by positivity) (fun n => by positivity) ?_ (fun n => ?_) n
  · simp [heunCoeff]
  · rw [coeff_one_rat]; simp only [heunCoeff]; norm_num
  · dsimp only [mid]; push_cast
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    nlinarith [mul_nonneg hn hn, mul_nonneg hn (mul_nonneg hn hn), mul_nonneg (mul_nonneg hn hn) (mul_nonneg hn hn)]

/-- If `−A f(n+2) = −M f(n+1) − B f(n)` with nonnegative `M` and `B`, all terms are nonnegative. -/
theorem nonneg_of_neg {f A M B : ℕ → ℚ} (h : ∀ n, A n * f (n + 2) = M n * f (n + 1) - B n * f n) (h0 : 0 ≤ f 0)
    (h1 : 0 ≤ f 1) (hA : ∀ n, A n < 0) (hB : ∀ n, 0 ≤ B n) (hM : ∀ n, M n ≤ 0) (n : ℕ) : 0 ≤ f n := by
  suffices H : ∀ n, 0 ≤ f n ∧ 0 ≤ f (n + 1) from (H n).1
  intro n
  induction n with
  | zero => exact ⟨h0, h1⟩
  | succ n ih =>
    refine ⟨ih.2, le_of_mul_le_mul_left ?_ (neg_pos.2 (hA n))⟩
    have e1 := mul_nonneg (neg_nonneg.2 (hM n)) ih.2
    have e2 := mul_nonneg (hB n) ih.1
    linarith [h n]

theorem nonneg_fcc (n : ℕ) : 0 ≤ heunCoeff (-3 : ℚ) 0 (1 / 2) 1 1 (1 / 2) n := by
  refine nonneg_of_neg (A := fun n => -3 * ((n + 2) * (n + 1 + 1))) (M := fun n => mid (-3) 0 (1 / 2) 1 1 (1 / 2) (n + 1))
    (B := fun n => (n + 1 / 2) * (n + 1)) (rec_rat (by norm_num) _ _ _ _) ?_ ?_
    (fun n => mul_neg_of_neg_of_pos (by norm_num) (by positivity)) (fun n => by positivity) (fun n => ?_) n
  · simp [heunCoeff]
  · rw [coeff_one_rat]; norm_num
  · dsimp only [mid]
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    nlinarith

theorem nonneg_bcc (n : ℕ) : 0 ≤ heunCoeff (-1 : ℚ) (-1 / 16) (1 / 4) (1 / 4) 1 (1 / 2) n := by
  refine nonneg_of_neg (A := fun n => -1 * ((n + 2) * (n + 1 + 1)))
    (M := fun n => mid (-1) (-1 / 16) (1 / 4) (1 / 4) 1 (1 / 2) (n + 1))
    (B := fun n => (n + 1 / 4) * (n + 1 / 4)) (rec_rat (by norm_num) _ _ _ _) ?_ ?_
    (fun n => mul_neg_of_neg_of_pos (by norm_num) (by positivity)) (fun n => by positivity) (fun n => ?_) n
  · simp [heunCoeff]
  · rw [coeff_one_rat]; norm_num
  · dsimp only [mid]
    have hn : (0 : ℚ) ≤ n := n.cast_nonneg
    nlinarith

/-- The coefficients of the square, written as a convolution. -/
theorem coeff_sq_eq (a q α β γ δ : ℚ) (n : ℕ) : coeff n (heunSeries a q α β γ δ ^ 2)
    = ∑ p ∈ antidiagonal n, heunCoeff a q α β γ δ p.1 * heunCoeff a q α β γ δ p.2 := by
  rw [pow_two, coeff_mul]; simp only [heunSeries, coeff_mk]

/-- Nonnegative coefficients are at most those of the square. -/
theorem heunCoeff_le_sq {a q α β γ δ : ℚ} (h : ∀ n, 0 ≤ heunCoeff a q α β γ δ n) (n : ℕ) :
    heunCoeff a q α β γ δ n ≤ coeff n (heunSeries a q α β γ δ ^ 2) := by
  rw [coeff_sq_eq]
  refine le_of_eq_of_le ?_ (single_le_sum (f := fun p : ℕ × ℕ => heunCoeff a q α β γ δ p.1 * heunCoeff a q α β γ δ p.2)
    (fun p _ => mul_nonneg (h _) (h _)) (mem_antidiagonal.2 (show ((0, n) : ℕ × ℕ).1 + ((0, n) : ℕ × ℕ).2 = n from zero_add n)))
  simp [heunCoeff]

end Heun
