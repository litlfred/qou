import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import MathlibExt.StickelbergerCongruence

/-!
# `p` is `λ^(p-1)` times a unit when `Φ_p(1 + λ) = 0` and `p` is nilpotent

Let `A` be a commutative ring and `λ ∈ A` with `Φ_p(1 + λ) = Σ_{i<p} (1 + λ)^i = 0`, for a
prime `p`. Expanding, `Σ_{j<p} C(p, j+1) λ^j = 0`, so `λ^(p-1) = -p (1 + λ w)` for some `w`,
because `p ∣ C(p, j+1)` for `j + 1 < p` and `C(p, 1) = p`. If `p` is nilpotent in `A`, so is
`λ`, `1 + λ w` is a unit, and `p = λ^(p-1) u` with `u` a unit (`natCast_eq_pow_mul_unit`).

This is the Eisenstein property of `Φ_p(1 + X)` used in Stickelberger's congruence: in
`A = (ℤ/p^N)[ζ_p]` with `λ = ζ_p - 1` it gives `p ∈ (λ^(p-1))`.
-/

namespace CyclotomicUniformizer

open Finset

/-- `Σ_{i<n} (1 + x)^i = Σ_{j<n} C(n, j+1) x^j` in any commutative ring. -/
theorem geom_sum_one_add (A : Type*) [CommRing A] (x : A) (n : ℕ) :
    ∑ i ∈ range n, (1 + x) ^ i = ∑ j ∈ range n, (n.choose (j + 1) : A) * x ^ j := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_range_succ, ih, add_comm (1 : A) x, add_pow]
    simp_rw [Nat.choose_succ_succ, Nat.cast_add, add_mul, sum_add_distrib, one_pow, mul_one]
    rw [sum_range_succ (fun j => (n.choose (j + 1) : A) * x ^ j) n, Nat.choose_succ_self,
      Nat.cast_zero, zero_mul, add_zero]
    rw [sum_congr rfl fun j _ => mul_comm (x ^ j) (n.choose j : A)]
    ring

/-- `p ∣ C(p, k)` for `0 < k < p` (Mathlib's `Nat.Prime.dvd_choose_self`, from
`(p - 1 + 1) C(p - 1, k - 1) = C(p, k) k` and `p ∤ k`). -/
theorem prime_dvd_choose {p k : ℕ} (hp : p.Prime) (hk : 0 < k) (hkp : k < p) : p ∣ p.choose k := by
  obtain ⟨n, rfl⟩ : ∃ n, p = n + 1 := ⟨p - 1, by have := hp.pos; omega⟩
  obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
  have h := Nat.add_one_mul_choose_eq n j
  have hd : n + 1 ∣ (n + 1).choose (j + 1) * (j + 1) := ⟨n.choose j, h.symm⟩
  rcases (Nat.Prime.dvd_mul hp).1 hd with h1 | h1
  · exact h1
  · exact absurd (Nat.le_of_dvd (by omega) h1) (by omega)

theorem natCast_eq_pow_mul_unit {A : Type*} [CommRing A] {p : ℕ} (hp : p.Prime) {lam : A}
    (hΦ : ∑ i ∈ range p, (1 + lam) ^ i = 0) (hnil : IsNilpotent (p : A)) :
    ∃ u : Aˣ, (p : A) = lam ^ (p - 1) * u := by
  obtain ⟨m, hm⟩ : ∃ m, p = m + 2 := ⟨p - 2, by have := hp.two_le; omega⟩
  rw [geom_sum_one_add] at hΦ
  rw [hm, sum_range_succ, sum_range_succ'] at hΦ
  have hdvd : ∀ j ∈ range m, (p : A) ∣ ((m + 2).choose (j + 1 + 1) : A) := fun j hj => by
    have hj' : j < m := mem_range.1 hj
    have hp' : (m + 2).Prime := hm ▸ hp
    rw [hm]
    exact Nat.cast_dvd_cast (prime_dvd_choose hp' (by omega) (by omega))
  obtain ⟨w, hw⟩ : (p : A) ∣ ∑ j ∈ range m, ((m + 2).choose (j + 1 + 1) : A) * lam ^ j :=
    dvd_sum fun j hj => dvd_mul_of_dvd_left (hdvd j hj) _
  have hmid : ∑ j ∈ range m, ((m + 2).choose (j + 1 + 1) : A) * lam ^ (j + 1) =
      lam * ((p : A) * w) := by
    rw [← hw, mul_sum]
    exact sum_congr rfl fun j _ => by ring
  rw [hmid, Nat.choose_one_right, Nat.choose_self, Nat.cast_one, one_mul, pow_zero, mul_one,
    ← hm] at hΦ
  have htop : lam ^ (p - 1) = -((p : A) * (1 + lam * w)) := by
    rw [show p - 1 = m + 1 by omega]
    linear_combination hΦ
  obtain ⟨N, hN⟩ := hnil
  have hlnil : IsNilpotent lam := ⟨(p - 1) * N, by
    rw [pow_mul, htop, neg_pow, mul_pow, hN, zero_mul, mul_zero]⟩
  have hu : IsUnit (lam * w + 1) := by
    rw [mul_comm]
    exact (Commute.isNilpotent_mul_left (Commute.all w lam) hlnil).isUnit_add_one
  refine ⟨-(hu.unit⁻¹), ?_⟩
  rw [htop, Units.val_neg, mul_neg, neg_mul, neg_neg, mul_assoc, add_comm (1 : A),
    IsUnit.mul_val_inv, mul_one]

/-- **Stickelberger's congruence in `A ⊇ ℤ[ζ_p]` with `p` nilpotent.** If `Φ_p(1 + λ) = 0`,
`p` is nilpotent in `A`, and `ω(x) ≡ x` modulo `p` for `x < p`, then for `a ≤ p - 2`,
`a! · Σ_{x<p} ω(x)^(p-1-a) (1 + λ)^x ≡ -λ^a` modulo `λ^(a+1)`. The ideal `(λ^(a+1))` contains
`p` by `natCast_eq_pow_mul_unit`, so `Stickelberger.gaussSum_congr` applies. -/
theorem gaussSum_congr_pow {A : Type*} [CommRing A] {p : ℕ} [hp : Fact p.Prime] {lam : A}
    (hΦ : ∑ i ∈ range p, (1 + lam) ^ i = 0) (hnil : IsNilpotent (p : A)) (ω : ℕ → A)
    (hω : ∀ x < p, (p : A) ∣ ω x - x) {a : ℕ} (ha : a + 2 ≤ p) :
    (a.factorial : A) * ∑ x ∈ range p, ω x ^ (p - 1 - a) * (1 + lam) ^ x + lam ^ a ∈
      Ideal.span {lam ^ (a + 1)} := by
  obtain ⟨u, hu⟩ := natCast_eq_pow_mul_unit hp.out hΦ hnil
  have hpI : (p : A) ∈ Ideal.span {lam ^ (a + 1)} := by
    rw [Ideal.mem_span_singleton, hu]
    exact dvd_mul_of_dvd_left (pow_dvd_pow lam (by omega)) _
  refine Stickelberger.gaussSum_congr _ lam ω a (by omega)
    (Ideal.mem_span_singleton_self _) hpI fun x hx => ?_
  obtain ⟨c, hc⟩ := hω x hx
  rw [hc]
  exact Ideal.mul_mem_right _ _ hpI

end CyclotomicUniformizer
