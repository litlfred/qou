import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import Mathlib.RingTheory.Ideal.Span
import QOU.Electromagnetism.SeriesRow

/-!
# Two clocks: quantum integers from the ticks of a clock, and the mark of two scales

Algebra for `docs/audits/2027-01-02-circle-and-real-line.md`. `[n]` is `ChainResponse.qnum q q' n`, with `q q' = 1`
where needed.

* `clock_product`: over a domain with a primitive `2n`-th root of one, `q^(n-1) [n]` is the product of `q - ω` over the
  `2n`-th roots of one without `1` and `-1`.
* `qnum_add`: `[m+n] = q^n [m] + q'^m [n]`.
* `two_scales`: `[m]` and `[n]` generate the same ideal as `[gcd m n]`. So the numerators `a[n] + b[m]` of the sums
  `a/[m] + b/[n]` are exactly the multiples of `[gcd m n]`.
* `strongest_difference`: `q^m/[m+1] - q^(m+d)/[m+1+d] = q' [d]/([m+1][m+1+d])`, cleared.
* `place_pays`, `losses_add_up`: in a row with one different letter, when a strand joins at the far end, the place `k`
  loses `q'^(2k+1)/([n][n+1])`, and the losses add up to the share of the new place, cleared.
* `turns`: `q [n][n+1]` is `q^(2n)` times two factors `1 - q'^(2n)`, `1 - q'^(2n+2)`, cleared.
-/

open Finset Polynomial

namespace QOU.Electromagnetism.TwoClocks

open QOU.BringsSurface.ChainResponse QOU.Electromagnetism.CircuitShares

section Clock

variable {R : Type*} [CommRing R]

/-- `q^n [n+1] = 1 + q^2 + … + q^(2n)`. -/
theorem qnum_shift (q q' : R) (h : q * q' = 1) (n : ℕ) :
    q ^ n * qnum q q' (n + 1) = ∑ k ∈ range (n + 1), (q ^ 2) ^ k := by
  induction n with
  | zero => simp [qnum]
  | succ n ih =>
    rw [sum_range_succ, ← ih, qnum_succ_left q q' (n + 1)]
    linear_combination (q ^ n * qnum q q' (n + 1)) * h

/-- **The clock.** The ticks are the `2(n+1)`-th roots of one, without `1` and `-1`. -/
theorem clock_product [IsDomain R] [DecidableEq R] (q q' : R) (h : q * q' = 1) (n : ℕ) {ζ : R}
    (hζ : IsPrimitiveRoot ζ (2 * (n + 1))) :
    ∏ ω ∈ ((nthRootsFinset (2 * (n + 1)) (1 : R)).erase 1).erase (-1), (q - ω) = q ^ n * qnum q q' (n + 1) := by
  have hpos : 0 < 2 * (n + 1) := by omega
  have hne : (-1 : R) ≠ 1 := by
    intro e
    have hs : (ζ ^ (n + 1)) ^ 2 = 1 := by rw [← pow_mul, mul_comm (n + 1) 2]; exact hζ.pow_eq_one
    have h1 : ζ ^ (n + 1) = 1 := by
      rcases mul_self_eq_one_iff.1 (show ζ ^ (n + 1) * ζ ^ (n + 1) = 1 by rw [← sq]; exact hs) with r | r
      · exact r
      · rw [r, e]
    exact hζ.pow_ne_one_of_pos_of_lt (by omega) (by omega) h1
  have m1 : (1 : R) ∈ nthRootsFinset (2 * (n + 1)) (1 : R) := by
    rw [mem_nthRootsFinset hpos]; exact one_pow _
  have m2 : (-1 : R) ∈ (nthRootsFinset (2 * (n + 1)) (1 : R)).erase 1 := by
    rw [mem_erase, mem_nthRootsFinset hpos]
    exact ⟨hne, by rw [pow_mul]; simp⟩
  have key : ∏ ω ∈ ((nthRootsFinset (2 * (n + 1)) (1 : R)).erase 1).erase (-1), (X - C ω) =
      ∑ k ∈ range (n + 1), ((X : R[X]) ^ 2) ^ k := by
    have hX : ((X : R[X]) ^ 2 - 1) ≠ 0 := by
      have := X_pow_sub_C_ne_zero (R := R) (n := 2) (by norm_num) 1
      simpa using this
    apply mul_right_cancel₀ hX
    rw [geom_sum_mul, ← pow_mul, X_pow_sub_one_eq_prod hpos hζ, ← mul_prod_erase _ _ m1, ← mul_prod_erase _ _ m2]
    simp only [map_neg, map_one]
    ring
  have := congrArg (eval q) key
  rw [eval_prod, eval_finsetSum] at this
  simpa [qnum_shift q q' h n] using this

end Clock

variable {R : Type*} [CommRing R]

/-- `[m+n] = q^n [m] + q'^m [n]`. -/
theorem qnum_add (q q' : R) (m n : ℕ) : qnum q q' (m + n) = q ^ n * qnum q q' m + q' ^ m * qnum q q' n := by
  induction n with
  | zero => simp [qnum]
  | succ n ih =>
    rw [← add_assoc, qnum_succ_right, ih, qnum_succ_right q q' n, pow_add]; ring

/-- `[m]` divides `[m k]`. -/
theorem qnum_dvd (q q' : R) (m k : ℕ) : qnum q q' m ∣ qnum q q' (m * k) := by
  induction k with
  | zero => simp [qnum]
  | succ k ih =>
    rw [Nat.mul_succ, qnum_add]
    exact dvd_add (ih.mul_left _) (dvd_mul_left _ _)

/-- **Two scales have the mark `[gcd m n]`.** -/
theorem two_scales (q q' : R) (h : q * q' = 1) (m n : ℕ) :
    Ideal.span {qnum q q' m, qnum q q' n} = Ideal.span {qnum q q' (Nat.gcd m n)} := by
  induction m, n using Nat.gcd.induction with
  | H0 n => simp [qnum]
  | H1 m n hm ih =>
    rw [Nat.gcd_rec, ← ih]
    obtain ⟨c, hc⟩ := qnum_dvd q q' m (n / m)
    have e : qnum q q' n = q ^ (n % m) * (qnum q q' m * c) + q' ^ (m * (n / m)) * qnum q q' (n % m) := by
      rw [← hc, ← qnum_add, Nat.div_add_mod]
    have hu : q ^ (m * (n / m)) * q' ^ (m * (n / m)) = 1 := by rw [← mul_pow, h, one_pow]
    apply le_antisymm <;> rw [Ideal.span_le, Set.insert_subset_iff, Set.singleton_subset_iff] <;>
      simp only [SetLike.mem_coe, Ideal.mem_span_pair]
    · exact ⟨⟨0, 1, by ring⟩, ⟨q' ^ (m * (n / m)), q ^ (n % m) * c, by rw [e]; ring⟩⟩
    · refine ⟨⟨-(q ^ (m * (n / m)) * q ^ (n % m) * c), q ^ (m * (n / m)), ?_⟩, ⟨1, 0, by ring⟩⟩
      rw [e]; linear_combination qnum q q' (n % m) * hu

/-- **The difference of the strongest shares** of `m + 1` and of `m + 1 + d` states. -/
theorem strongest_difference (q q' : R) (h : q * q' = 1) (m d : ℕ) :
    q ^ m * qnum q q' (m + 1 + d) - q ^ (m + d) * qnum q q' (m + 1) = q' * qnum q q' d := by
  have hu : q ^ m * q' ^ m = 1 := by rw [← mul_pow, h, one_pow]
  rw [qnum_add, pow_add q m d, pow_succ q' m]
  linear_combination (q' * qnum q q' d) * hu

/-- **What a place pays.** With `n = m + 1` strands the place `k` has the share `q^m q'^(2k)/[m+1]`, and after one more
strand `q^(m+1) q'^(2k)/[m+2]`. The difference is `q'^(2k+1)/([m+1][m+2])`. -/
theorem place_pays (q q' : R) (h : q * q' = 1) (m k : ℕ) :
    q ^ m * q' ^ (2 * k) * qnum q q' (m + 2) - q ^ (m + 1) * q' ^ (2 * k) * qnum q q' (m + 1) = q' ^ (2 * k + 1) := by
  have e := strongest_difference q q' h m 1
  have o : qnum q q' 1 = 1 := by simp [qnum]
  rw [o] at e
  rw [pow_succ q' (2 * k)]
  linear_combination q' ^ (2 * k) * e

/-- **The losses add up** to the share `q'^(m+1)/[m+2]` of the new place, times `[m+1][m+2]`. -/
theorem losses_add_up (q q' : R) (h : q * q' = 1) (m : ℕ) :
    ∑ k ∈ range (m + 1), q' ^ (2 * k + 1) = q' ^ (m + 1) * qnum q q' (m + 1) := by
  have e := SeriesRow.row_sum q q' h m
  simp only [pow_succ q' (2 * _), ← sum_mul]
  rw [e, pow_succ]; ring

/-- **The turn in front.** -/
theorem turns (q q' : R) (h : q * q' = 1) (n : ℕ) :
    q * qnum q q' n * qnum q q' (n + 1) * (1 - q' ^ 2) ^ 2 =
      q ^ (2 * n) * (1 - q' ^ (2 * n)) * (1 - q' ^ (2 * (n + 1))) := by
  have g (k : ℕ) : qnum q q' k * (q - q') = q ^ k - q' ^ k := (Commute.all q q').geom_sum₂_mul k
  have hu (k : ℕ) : q ^ k * q' ^ k = 1 := by rw [← mul_pow, h, one_pow]
  have f (k : ℕ) : q * (qnum q q' k * (1 - q' ^ 2)) = q ^ k * (1 - q' ^ (2 * k)) := by
    have e := g k
    linear_combination e + q' ^ k * hu k + (-(q' * qnum q q' k)) * h
  have a := f n
  have b := f (n + 1)
  have c : qnum q q' (n + 1) * (1 - q' ^ 2) = q ^ n * (1 - q' ^ (2 * (n + 1))) := by
    linear_combination q' * b - (qnum q q' (n + 1) * (1 - q' ^ 2) - q ^ n * (1 - q' ^ (2 * (n + 1)))) * h
  calc _ = q * (qnum q q' n * (1 - q' ^ 2)) * (qnum q q' (n + 1) * (1 - q' ^ 2)) := by ring
    _ = _ := by rw [a, c]; ring

end QOU.Electromagnetism.TwoClocks
