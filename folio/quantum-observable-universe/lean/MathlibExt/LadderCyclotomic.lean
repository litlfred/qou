/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.Tactic.LinearCombination

/-!
# Fibonacci polynomials at `q - q⁻¹` and cyclotomic polynomials

The recurrence `x_{n+2} = h x_{n+1} + x_n` of the quadratic Hecke relation has the fundamental
solution `F_n(h)`: `F_0 = 0`, `F_1 = 1`. At `h = q - q⁻¹` and for odd `n`,

  `q^{n-1} F_n(q - q⁻¹) = ∏_{d ∣ n, d ≠ 1} Φ_{4d}(q)`,

over any commutative ring in which `q` is a unit. For an odd prime `p` the product is `Φ_{4p}(q)`.
So `q² (1 + h²) = Φ₁₂(q)` and `q⁴ (1 + 3h² + h⁴) = Φ₂₀(q)`.
-/

namespace LadderCyclotomic

open Polynomial Finset

/-- The Fibonacci polynomials, evaluated at `h`. -/
def fib {R : Type*} [CommRing R] (h : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => h * fib h (n + 1) + fib h n

/-- The polynomials `q^{n-1} F_n(q - q⁻¹)` in `q`. -/
noncomputable def cleared : ℕ → ℤ[X]
  | 0 => 0
  | 1 => 1
  | n + 2 => (X ^ 2 - 1) * cleared (n + 1) + X ^ 2 * cleared n

lemma cleared_mul (n : ℕ) : cleared n * (X ^ 2 + 1) = X ^ (2 * n) - (-1) ^ n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [cleared]
  | one => simp [cleared]
  | more n h0 h1 =>
    rw [cleared, show 2 * (n + 2) = 2 * n + 4 by ring, pow_add X, pow_add (-1 : ℤ[X])]
    rw [show 2 * (n + 1) = 2 * n + 2 by ring, pow_add X, pow_succ (-1 : ℤ[X])] at h1
    linear_combination (X ^ 2 - 1) * h1 + X ^ 2 * h0

/-- The solution of the recurrence, cleared of denominators. -/
lemma pow_mul_fib {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) (n : ℕ) :
    q ^ n * fib (q - qi) n = q * aeval q (cleared n) := by
  induction n using Nat.twoStepInduction with
  | zero => simp [fib, cleared]
  | one => simp [fib, cleared]
  | more n h0 h1 =>
    simp only [fib, cleared, map_add, map_mul, map_sub, map_pow, aeval_X, map_one]
    linear_combination (q ^ 2 - 1) * h1 + q ^ 2 * h0 - q ^ (n + 1) * fib (q - qi) (n + 1) * hq

/-- `X^{2n} + 1 = ∏_{d ∣ n} Φ_{4d}` for odd `n`. -/
lemma pow_add_one_eq_prod {n : ℕ} (hn : Odd n) :
    (X : ℤ[X]) ^ (2 * n) + 1 = ∏ d ∈ n.divisors, cyclotomic (4 * d) ℤ := by
  have hpos : 0 < n := hn.pos
  have h4 := prod_cyclotomic_eq_X_pow_sub_one (show 0 < 4 * n by omega) ℤ
  have h2 := prod_cyclotomic_eq_X_pow_sub_one (show 0 < 2 * n by omega) ℤ
  have hsplit : (4 * n).divisors = (2 * n).divisors ∪ n.divisors.image (4 * ·) := by
    ext d
    simp only [mem_union, mem_image, Nat.mem_divisors]
    constructor
    · rintro ⟨hd, -⟩
      by_cases h : d ∣ 2 * n
      · exact Or.inl ⟨h, by omega⟩
      · right
        have h4d : 4 ∣ d := by
          by_contra hc
          apply h
          have hc2 : d.Coprime 4 ∨ ∃ e, d = 2 * e ∧ e.Coprime 2 := by
            rcases Nat.even_or_odd' d with ⟨e, rfl | rfl⟩
            · refine Or.inr ⟨e, rfl, ?_⟩
              rw [Nat.coprime_two_right]
              by_contra hne
              obtain ⟨f, rfl⟩ := Nat.not_odd_iff_even.1 hne
              exact hc ⟨f, by ring⟩
            · left
              rw [show 4 = 2 ^ 2 by norm_num]
              exact Nat.Coprime.pow_right 2 (Nat.coprime_two_right.2 ⟨e, rfl⟩)
          rcases hc2 with hc2 | ⟨e, rfl, he⟩
          · exact (hc2.dvd_of_dvd_mul_left hd).mul_left 2
          · refine mul_dvd_mul_left 2 (he.dvd_of_dvd_mul_left (?_ : e ∣ 2 * n))
            exact Nat.dvd_of_mul_dvd_mul_left two_pos (by rw [← mul_assoc]; exact hd)
        obtain ⟨e, rfl⟩ := h4d
        exact ⟨e, ⟨Nat.dvd_of_mul_dvd_mul_left (by norm_num) hd, by omega⟩, rfl⟩
    · rintro (⟨hd, -⟩ | ⟨e, ⟨he, -⟩, rfl⟩)
      · exact ⟨hd.trans ⟨2, by ring⟩, by omega⟩
      · exact ⟨mul_dvd_mul_left 4 he, by omega⟩
  have hdisj : Disjoint (2 * n).divisors (n.divisors.image (4 * ·)) := by
    rw [disjoint_left]
    simp only [mem_image, Nat.mem_divisors, not_exists, not_and]
    rintro _ ⟨hd, -⟩ e - rfl
    obtain ⟨c, hc⟩ := hd
    obtain ⟨m, hm⟩ := hn
    have : n = 2 * (e * c) := by linarith
    omega
  rw [hsplit, prod_union hdisj, h2, prod_image fun a _ b _ h => by simpa using h] at h4
  have hne : (X : ℤ[X]) ^ (2 * n) - 1 ≠ 0 := X_pow_sub_C_ne_zero (by omega) 1
  refine mul_left_cancel₀ hne ?_
  rw [h4]; ring

lemma cyclotomic_four : cyclotomic 4 ℤ = X ^ 2 + 1 := by
  have h := pow_add_one_eq_prod (n := 1) odd_one
  simpa using h.symm

/-- `q^{n-1} F_n(q - q⁻¹)`, as a polynomial, is the product of the `Φ_{4d}`, `d ∣ n`, `d ≠ 1`. -/
theorem cleared_eq_prod {n : ℕ} (hn : Odd n) :
    cleared n = ∏ d ∈ n.divisors.erase 1, cyclotomic (4 * d) ℤ := by
  have h := cleared_mul n
  rw [hn.neg_one_pow, sub_neg_eq_add, pow_add_one_eq_prod hn,
    ← prod_erase_mul _ _ (Nat.one_mem_divisors.2 hn.pos.ne'), mul_one, cyclotomic_four] at h
  exact mul_right_cancel₀ (cyclotomic_four ▸ cyclotomic_ne_zero 4 ℤ) h

/-- **The odd ladder polynomials are products of cyclotomic polynomials**, over any commutative
ring in which `q` is a unit. -/
theorem pow_mul_fib_eq_prod {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) {n : ℕ}
    (hn : Odd n) :
    q ^ (n - 1) * fib (q - qi) n = ∏ d ∈ n.divisors.erase 1, (cyclotomic (4 * d) R).eval q := by
  obtain ⟨m, rfl⟩ := hn
  have h := pow_mul_fib hq (2 * m + 1)
  have h' : q ^ (2 * m) * fib (q - qi) (2 * m + 1) = aeval q (cleared (2 * m + 1)) := by
    linear_combination qi * h - (q ^ (2 * m) * fib (q - qi) (2 * m + 1) -
      aeval q (cleared (2 * m + 1))) * hq
  rw [Nat.add_sub_cancel, h', cleared_eq_prod ⟨m, rfl⟩, map_prod]
  refine prod_congr rfl fun d _ => ?_
  rw [← map_cyclotomic_int (4 * d) R, eval_map, aeval_def, algebraMap_int_eq]

/-- For an odd prime `p` the ladder polynomial of index `p` is `Φ_{4p}(q)`. -/
theorem pow_mul_fib_prime {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) {p : ℕ}
    (hp : p.Prime) (h2 : p ≠ 2) :
    q ^ (p - 1) * fib (q - qi) p = (cyclotomic (4 * p) R).eval q := by
  rw [pow_mul_fib_eq_prod hq (hp.odd_of_ne_two h2), hp.divisors,
    erase_insert (by simpa using hp.one_lt.ne), prod_singleton]

/-- `q² (1 + h²) = Φ₁₂(q)` and `q⁴ (1 + 3h² + h⁴) = Φ₂₀(q)` for `h = q - q⁻¹`. -/
theorem ladder_cyclotomic {R : Type*} [CommRing R] {q qi h : R} (hq : q * qi = 1)
    (hh : h = q - qi) :
    q ^ 2 * (1 + h ^ 2) = (cyclotomic 12 R).eval q ∧
      q ^ 4 * (1 + 3 * h ^ 2 + h ^ 4) = (cyclotomic 20 R).eval q := by
  subst hh
  have h3 := pow_mul_fib_prime hq Nat.prime_three (by norm_num)
  have h5 := pow_mul_fib_prime hq Nat.prime_five (by norm_num)
  simp only [fib, Nat.reduceSub, Nat.reduceMul] at h3 h5
  exact ⟨by linear_combination h3, by linear_combination h5⟩

end LadderCyclotomic
