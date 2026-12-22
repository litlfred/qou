/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.Tactic.LinearCombination

/-!
# Kontsevich's strange sum at a root of unity

For a primitive `N`-th root of unity `q` in a domain, twice the sum `∑_{n<N} (1-q)(1-q²)⋯(1-qⁿ)` is
an explicit sum of `N` terms, each a root of unity up to sign times `3k - (3k+2) q^{2k+1}`. It is the
finite form, at a root of unity, of Zagier's identity for the function `∑ₙ (q;q)ₙ`.

The proof: `T(x) = ∑_{n<N} xⁿ (1-x)(1-qx)⋯(1-qⁿx)` satisfies
`T(x) = (1 - q x²)(1 - x^N + x^{2N}) - q² x³ T(q x)`. Iterating this `N` times returns to `T(x)`, so
`(1 + x^{3N}) T(x)` is explicit, and the sum in question is `-T'(1)`.

-- Ref: [zagier2001strange]
-/

set_option autoImplicit false

open Finset Polynomial

namespace StrangeSum

section Ring

variable {A : Type*} [CommRing A]

/-- `T(x) = ∑_{n<N} xⁿ (x;q)_{n+1}`. -/
def T (q : A) (N : ℕ) (x : A) : A := ∑ n ∈ range N, x ^ n * ∏ i ∈ range (n + 1), (1 - q ^ i * x)

/-- The functional equation of `T`, for every `q`. -/
theorem T_eq (q x : A) (N : ℕ) :
    T q N x = 1 - q * x ^ 2 - q ^ 2 * x ^ 3 * T q N (q * x) -
      x ^ N * (1 - q ^ (N + 1) * x ^ 2) * ∏ i ∈ range N, (1 - q ^ (i + 1) * x) := by
  induction N with
  | zero => simp [T]
  | succ N ih =>
    have hT : ∀ y, T q (N + 1) y = T q N y + y ^ N * ∏ i ∈ range (N + 1), (1 - q ^ i * y) :=
      fun y => sum_range_succ _ _
    have h₁ : ∏ i ∈ range (N + 1), (1 - q ^ i * x) =
        (1 - x) * ∏ i ∈ range N, (1 - q ^ (i + 1) * x) := by
      rw [prod_range_succ', pow_zero, one_mul, mul_comm]
    have h₂ : ∏ i ∈ range (N + 1), (1 - q ^ i * (q * x)) =
        ∏ i ∈ range (N + 1), (1 - q ^ (i + 1) * x) :=
      prod_congr rfl fun i _ => by ring
    rw [hT, hT, h₁, h₂, ih, prod_range_succ]
    ring

/-- The functional equation when `(qx;q)_N = 1 - x^N` and `q^N = 1`. -/
theorem T_eq_of_pow_eq_one {q x : A} {N : ℕ} (hq : q ^ N = 1)
    (hx : ∏ i ∈ range N, (1 - q ^ (i + 1) * x) = 1 - x ^ N) :
    T q N x = (1 - x ^ N + x ^ (2 * N)) * (1 - q * x ^ 2) - q ^ 2 * x ^ 3 * T q N (q * x) := by
  rw [T_eq, hx, pow_succ q N, hq]
  ring

/-- The functional equation iterated `m` times. -/
theorem T_iterate {q x : A} {N : ℕ} (hq : q ^ N = 1)
    (hx : ∀ k : ℕ, ∏ i ∈ range N, (1 - q ^ (i + 1) * (q ^ k * x)) = 1 - (q ^ k * x) ^ N) (m : ℕ) :
    T q N x = (1 - x ^ N + x ^ (2 * N)) *
        ∑ k ∈ range m, (∏ j ∈ range k, -q ^ (3 * j + 2)) * x ^ (3 * k) * (1 - q ^ (2 * k + 1) * x ^ 2) +
      (∏ j ∈ range m, -q ^ (3 * j + 2)) * x ^ (3 * m) * T q N (q ^ m * x) := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hk : ∀ e, (q ^ m * x) ^ (e * N) = x ^ (e * N) := fun e => by
      rw [mul_pow, ← pow_mul, mul_comm m, mul_assoc, mul_comm N, ← mul_assoc, mul_comm _ N, pow_mul q N,
        hq, one_pow, one_mul]
    have h := T_eq_of_pow_eq_one hq (hx m)
    have h1 := hk 1
    rw [one_mul] at h1
    rw [h1, hk 2] at h
    rw [ih, h, sum_range_succ, prod_range_succ, ← mul_assoc q, ← pow_succ']
    ring

end Ring

/-- `∏_{i<N} (x - qⁱ y) = x^N - y^N` for a primitive `N`-th root of unity `q`. -/
theorem prod_sub_pow_mul {A : Type*} [CommRing A] [IsDomain A] {q : A} {N : ℕ} (hN : 0 < N)
    (hq : IsPrimitiveRoot q N) (x y : A) : ∏ i ∈ range N, (x - q ^ i * y) = x ^ N - y ^ N := by
  rw [hq.pow_sub_pow_eq_prod_sub_mul x y hN]
  refine prod_bij (fun i _ => q ^ i) ?_ ?_ ?_ fun _ _ => rfl
  · intro i _
    rw [mem_nthRootsFinset hN, ← pow_mul, mul_comm, pow_mul, hq.pow_eq_one, one_pow]
  · intro i hi j hj h
    exact hq.pow_inj (mem_range.mp hi) (mem_range.mp hj) h
  · intro z hz
    rw [mem_nthRootsFinset hN] at hz
    haveI : NeZero N := ⟨hN.ne'⟩
    obtain ⟨i, hi, h⟩ := hq.eq_pow_of_pow_eq_one hz
    exact ⟨i, mem_range.mpr hi, h⟩

variable {R : Type*} [CommRing R] [IsDomain R]

/-- **The strange sum at a root of unity.** Twice `∑_{n<N} (q;q)_n` is an explicit sum of `N` terms. -/
theorem two_mul_sum_prod {q : R} {N : ℕ} (hN : 0 < N) (hq : IsPrimitiveRoot q N) :
    2 * ∑ n ∈ range N, ∏ i ∈ range n, (1 - q ^ (i + 1)) =
      -∑ k ∈ range N, (∏ j ∈ range k, -q ^ (3 * j + 2)) *
        (3 * k - (3 * k + 2) * q ^ (2 * k + 1)) := by
  have hqC : IsPrimitiveRoot (C q) N := hq.map_of_injective C_injective
  have hqN : (C q : R[X]) ^ N = 1 := hqC.pow_eq_one
  have hprod : ∀ y : R[X], ∏ i ∈ range N, (1 - C q ^ (i + 1) * y) = 1 - y ^ N := by
    intro y
    have := prod_sub_pow_mul hN hqC 1 (C q * y)
    rw [one_pow, mul_pow, hqN, one_mul] at this
    rw [← this]
    exact prod_congr rfl fun i _ => by ring
  have hlast : ∏ j ∈ range N, -(C q : R[X]) ^ (3 * j + 2) = -1 := by
    have h₀ : ∏ i ∈ range N, -(C q : R[X]) ^ i = -1 := by
      have := prod_sub_pow_mul hN hqC 0 1
      simpa [zero_pow hN.ne'] using this
    have h₁ : ∀ j ∈ range N, -(C q : R[X]) ^ (3 * j + 2) = (-(C q : R[X]) ^ j) ^ 3 * C q ^ 2 :=
      fun j _ => by ring
    rw [prod_congr rfl h₁, prod_mul_distrib, prod_pow, h₀, prod_const, card_range, ← pow_mul,
      mul_comm 2, pow_mul, hqN]
    ring
  have h := T_iterate (x := X) hqN (fun k => hprod _) N
  rw [hlast, hqN, one_mul] at h
  -- `T(x) = (1 - x) F(x)`
  set F : R[X] := ∑ n ∈ range N, X ^ n * ∏ i ∈ range n, (1 - C q ^ (i + 1) * X) with hF
  have hTF : T (C q) N X = (1 - X) * F := by
    rw [T, hF, mul_sum]
    refine sum_congr rfl fun n _ => ?_
    rw [prod_range_succ', pow_zero, one_mul]
    ring
  have hF1 : F.eval 1 = ∑ n ∈ range N, ∏ i ∈ range n, (1 - q ^ (i + 1)) := by
    simp [hF, eval_finset_sum, eval_prod]
  set P : R[X] := ∑ k ∈ range N, (∏ j ∈ range k, -C q ^ (3 * j + 2)) * X ^ (3 * k) *
    (1 - C q ^ (2 * k + 1) * X ^ 2) with hP
  have hP' : (derivative P).eval 1 = ∑ k ∈ range N, (∏ j ∈ range k, -q ^ (3 * j + 2)) *
      (3 * k - (3 * k + 2) * q ^ (2 * k + 1)) := by
    rw [hP, derivative_sum, eval_finset_sum]
    refine sum_congr rfl fun k _ => ?_
    have : ∏ j ∈ range k, -(C q : R[X]) ^ (3 * j + 2) = C (∏ j ∈ range k, -q ^ (3 * j + 2)) := by
      rw [map_prod]
      exact prod_congr rfl fun j _ => by simp
    rw [this, ← C_pow, mul_assoc]
    simp only [derivative_mul, derivative_C, derivative_sub, derivative_one, derivative_X_pow,
      eval_add, eval_mul, eval_sub, eval_pow, eval_X, eval_C, eval_one, eval_zero,
      one_pow]
    push_cast
    ring
  rw [hTF] at h
  have h0 := congrArg (eval 1) h
  have h1 := congrArg (fun g => eval 1 (derivative g)) h
  simp only [derivative_mul, derivative_sub, derivative_one, derivative_X, derivative_X_pow,
    derivative_add, derivative_neg, eval_add, eval_mul, eval_sub, eval_neg, eval_pow, eval_X, eval_one,
    eval_zero, eval_C, one_pow] at h0 h1
  rw [hP', hF1] at h1
  linear_combination -h1 + (((2 * N : ℕ) : R) - N) * h0

end StrangeSum
