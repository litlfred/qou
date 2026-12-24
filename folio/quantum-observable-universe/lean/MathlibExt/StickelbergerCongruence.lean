import Mathlib.FieldTheory.Finite.Basic
import Mathlib.RingTheory.Polynomial.Pochhammer
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.Tactic.LinearCombination

/-!
# Stickelberger's congruence for Gauss sums over a prime field

Let `p` be a prime, `λ` an element of a commutative ring `A`, and `ω : ℕ → A` a function that
agrees with the identity modulo an ideal `I`, on `0, …, p - 1`. If `p ∈ I` and `λ^(a+1) ∈ I`, with
`a ≤ p - 1`, then

  `a! · Σ_{x < p} ω(x)^(p-1-a) (1 + λ)^x ≡ -λ^a  (mod I)`  (`gaussSum_congr`).

The bound `a ≤ p - 1` is sharp: for `a ≥ p`, `a!` is divisible by `p`, and the congruence
would say `λ^a ∈ I`.

Take `A = ℤ[ζ_p, ζ_{p-1}]`, `λ = ζ_p - 1`, `I = 𝔓^(a+1)` for the prime `𝔓` above `p`, and `ω`
the Teichmüller character, read on `ℕ` through `ℕ → 𝔽_p` with `ω(0) = 0`. Since `ℚ(ζ_p)/ℚ` is
totally ramified at `p`, `p ∈ 𝔓^(p-1)` and `ω(x) ≡ x` modulo `𝔓^(p-1)`, so the hypotheses hold
for `a ≤ p - 2`. On `𝔽_p^×`, `ω^{-a} = ω^(p-1-a)`, and the `x = 0` term vanishes, so the sum is
the Gauss sum `g(ω^{-a})`. As `a!` is a unit modulo `𝔓^(a+1)`, the congruence is
Stickelberger's: `g(ω^{-a}) ≡ -λ^a / a!` modulo `𝔓^(a+1)` (Stickelberger 1890; Washington,
*Introduction to Cyclotomic Fields*, §6.2; Berndt–Evans–Williams, *Gauss and Jacobi Sums*,
Ch. 11). The form proved here multiplies through by `a!`, so it holds in any ring. The
statement here needs no root of unity, no prime ideal and no number field: only the three
memberships.

The one arithmetic input is the sum of powers over `𝔽_p`: `Σ_x x^i = 0` for `i < p - 1` and
`Σ_x x^(p-1) = -1` (`FiniteField.sum_pow_lt_card_sub_one` and `sum_pow_card_sub_one` below).
-/

namespace Stickelberger

open Finset Polynomial Nat

variable {p : ℕ} [hp : Fact p.Prime]

/-- A sum over `0, …, p - 1` is a sum over `ZMod p`. -/
theorem sum_range_eq_sum_zmod {M : Type*} [AddCommMonoid M] (f : ZMod p → M) :
    ∑ x ∈ range p, f x = ∑ x : ZMod p, f x := by
  obtain ⟨n, rfl⟩ : ∃ n, p = n + 1 := ⟨p - 1, (Nat.sub_add_cancel hp.out.one_lt.le).symm⟩
  rw [← Fin.sum_univ_eq_sum_range (fun i => f i)]
  exact Fintype.sum_congr _ _ fun i => congrArg f (ZMod.natCast_zmod_val (n := n + 1) i)

/-- `Σ_{x ∈ 𝔽_p} x^(p-1) = -1`. -/
theorem sum_pow_card_sub_one : ∑ x : ZMod p, x ^ (p - 1) = -1 := by
  rw [← Finset.sum_erase_add _ _ (mem_univ (0 : ZMod p)), zero_pow (by
    have := hp.out.two_le; omega), add_zero]
  rw [Finset.sum_congr rfl fun x hx => ZMod.pow_card_sub_one_eq_one (ne_of_mem_erase hx)]
  simp only [sum_const, card_erase_of_mem (mem_univ _), nsmul_eq_mul, mul_one]
  rw [Finset.card_univ, ZMod.card, Nat.cast_sub hp.out.one_lt.le, ZMod.natCast_self, Nat.cast_one, zero_sub]

/-- `Σ_{x ∈ 𝔽_p} x^i = 0` for `i < p - 1`. -/
theorem sum_pow_lt (i : ℕ) (h : i < p - 1) : ∑ x : ZMod p, x ^ i = 0 :=
  FiniteField.sum_pow_lt_card_sub_one (ZMod p) i (by rwa [ZMod.card])

/-- **The power sums of a falling factorial.** For `k ≤ a ≤ p - 1` and `b = p - 1 - a`,
`Σ_{x ∈ 𝔽_p} x^b · x(x - 1)⋯(x - k + 1)` is `-1` when `k = a` and `0` when `k < a`: the
polynomial `x^b (x)_k` has degree `b + k ≤ p - 1`, with equality only when `k = a`, and it is monic. -/
theorem sum_pow_mul_descPochhammer (a k : ℕ) (hk : k ≤ a) (ha : a + 1 ≤ p) :
    ∑ x : ZMod p, x ^ (p - 1 - a) * (descPochhammer (ZMod p) k).eval x =
      if k = a then -1 else 0 := by
  have hdeg : (descPochhammer (ZMod p) k).natDegree < k + 1 := by
    rw [descPochhammer_natDegree]; omega
  simp_rw [eval_eq_sum_range' hdeg, Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [show ∀ (x : ZMod p) (j : ℕ), x ^ (p - 1 - a) * ((descPochhammer (ZMod p) k).coeff j * x ^ j)
      = (descPochhammer (ZMod p) k).coeff j * x ^ (p - 1 - a + j) from fun x j => by ring,
    ← Finset.mul_sum]
  rw [Finset.sum_range_succ]
  have hlow : ∑ j ∈ range k, (descPochhammer (ZMod p) k).coeff j * ∑ x : ZMod p, x ^ (p - 1 - a + j)
      = 0 := Finset.sum_eq_zero fun j hj => by
    rw [sum_pow_lt _ (by rw [mem_range] at hj; omega), mul_zero]
  have hc : (descPochhammer (ZMod p) k).coeff k = 1 := by
    have := (monic_descPochhammer (ZMod p) k).coeff_natDegree
    rwa [descPochhammer_natDegree] at this
  rw [hlow, zero_add, hc, one_mul]
  split_ifs with h
  · subst h
    rw [show p - 1 - k + k = p - 1 by omega, sum_pow_card_sub_one]
  · exact sum_pow_lt _ (by omega)

/-- The same power sums with binomial coefficients, as natural numbers reduced modulo `p`:
`Σ_{x<p} x^b · a! C(x, k) ≡ -1` if `k = a`, and `≡ 0` if `k < a`. Here `a! C(x, k)` is
`(k+1)(k+2)⋯a` times the falling factorial `x(x - 1)⋯(x - k + 1)`. -/
theorem natSum_choose (a k : ℕ) (hk : k ≤ a) (ha : a + 1 ≤ p) :
    ((∑ x ∈ range p, x ^ (p - 1 - a) * (a ! * x.choose k) : ℕ) : ZMod p) =
      if k = a then -1 else 0 := by
  set c := (k + 1).ascFactorial (a - k) with hc
  have hfac : ∀ x : ℕ, a ! * x.choose k = c * x.descFactorial k := fun x => by
    rw [Nat.descFactorial_eq_factorial_mul_choose, ← mul_assoc, mul_comm c,
      Nat.factorial_mul_ascFactorial, Nat.add_sub_cancel' hk]
  simp_rw [hfac]
  push_cast
  simp_rw [← descPochhammer_eval_eq_descFactorial (ZMod p)]
  rw [sum_range_eq_sum_zmod (fun y : ZMod p =>
    y ^ (p - 1 - a) * ((c : ZMod p) * (descPochhammer (ZMod p) k).eval y))]
  simp_rw [show ∀ y : ZMod p, y ^ (p - 1 - a) * ((c : ZMod p) *
      (descPochhammer (ZMod p) k).eval y) = (c : ZMod p) *
      (y ^ (p - 1 - a) * (descPochhammer (ZMod p) k).eval y) from fun y => by ring,
    ← Finset.mul_sum, sum_pow_mul_descPochhammer a k hk ha]
  split_ifs with h
  · subst h; rw [hc, Nat.sub_self, Nat.ascFactorial_zero, Nat.cast_one, one_mul]
  · rw [mul_zero]

/-- **Stickelberger's congruence for Gauss sums over `𝔽_p`.** Let `I` be an ideal of a
commutative ring `A`, `λ ∈ A` with `λ^(a+1) ∈ I`, `p ∈ I`, and `ω(x) ≡ x (mod I)` for `x < p`.
Then for `a ≤ p - 1`,
`a! · Σ_{x<p} ω(x)^(p-1-a) (1 + λ)^x + λ^a ∈ I`. -/
theorem gaussSum_congr {A : Type*} [CommRing A] (I : Ideal A) (lam : A) (ω : ℕ → A) (a : ℕ)
    (ha : a + 1 ≤ p) (hlam : lam ^ (a + 1) ∈ I) (hpI : (p : A) ∈ I)
    (hω : ∀ x < p, ω x - x ∈ I) :
    (a ! : A) * ∑ x ∈ range p, ω x ^ (p - 1 - a) * (1 + lam) ^ x + lam ^ a ∈ I := by
  rw [← Ideal.Quotient.eq_zero_iff_mem]
  set π := Ideal.Quotient.mk I
  set L := π lam
  have hL : L ^ (a + 1) = 0 := by
    rw [← map_pow]; exact Ideal.Quotient.eq_zero_iff_mem.mpr hlam
  have hp0 : (p : A ⧸ I) = 0 := by
    rw [← map_natCast π]; exact Ideal.Quotient.eq_zero_iff_mem.mpr hpI
  have hdvd : ∀ n : ℕ, p ∣ n → (n : A ⧸ I) = 0 := fun n ⟨t, ht⟩ => by
    rw [ht, Nat.cast_mul, hp0, zero_mul]
  have hω' : ∀ x < p, π (ω x) = x := fun x hx => by
    rw [← sub_eq_zero, ← map_natCast π, ← map_sub]
    exact Ideal.Quotient.eq_zero_iff_mem.mpr (hω x hx)
  have hbin : ∀ x : ℕ, (1 + L) ^ x = ∑ k ∈ range (a + 1), L ^ k * (x.choose k : A ⧸ I) := by
    intro x
    rw [add_comm, add_pow]
    simp only [one_pow, mul_one]
    rw [Finset.sum_subset (range_subset_range.2 (by omega : x + 1 ≤ x + a + 2)) fun k _ hk => by
        rw [Nat.choose_eq_zero_of_lt (by rw [mem_range] at hk; omega), Nat.cast_zero, mul_zero],
      ← Finset.sum_subset (range_subset_range.2 (by omega : a + 1 ≤ x + a + 2)) fun k _ hk => by
        rw [pow_eq_zero_of_le (by rw [mem_range] at hk; omega) hL, zero_mul]]
  simp only [map_add, map_mul, map_sum, map_pow, map_natCast, map_one]
  rw [Finset.sum_congr rfl fun x hx => by rw [hω' x (mem_range.mp hx), hbin x]]
  have hswap : ((a ! : ℕ) : A ⧸ I) * ∑ x ∈ range p, (x : A ⧸ I) ^ (p - 1 - a) *
      ∑ k ∈ range (a + 1), L ^ k * (x.choose k : A ⧸ I) =
      ∑ k ∈ range (a + 1), L ^ k *
        ((∑ x ∈ range p, x ^ (p - 1 - a) * (a ! * x.choose k) : ℕ) : A ⧸ I) := by
    push_cast
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun x _ => by ring
  rw [hswap, Finset.sum_range_succ]
  have hlow : ∑ k ∈ range a, L ^ k *
      ((∑ x ∈ range p, x ^ (p - 1 - a) * (a ! * x.choose k) : ℕ) : A ⧸ I) = 0 :=
    Finset.sum_eq_zero fun k hk => by
      have hk' := mem_range.mp hk
      have h0 := natSum_choose a k hk'.le ha
      rw [if_neg hk'.ne] at h0
      rw [hdvd _ ((ZMod.natCast_eq_zero_iff _ _).mp h0), mul_zero]
  have htop : ((∑ x ∈ range p, x ^ (p - 1 - a) * (a ! * x.choose a) : ℕ) : A ⧸ I) = -1 := by
    have h1 := natSum_choose a a le_rfl ha
    rw [if_pos rfl] at h1
    have h2 : ((∑ x ∈ range p, x ^ (p - 1 - a) * (a ! * x.choose a) + 1 : ℕ) : ZMod p) = 0 := by
      push_cast at h1 ⊢; rw [h1]; ring
    have h3 := hdvd _ ((ZMod.natCast_eq_zero_iff _ _).mp h2)
    push_cast at h3 ⊢
    linear_combination h3
  rw [hlow, htop]
  ring

end Stickelberger
