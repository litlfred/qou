/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.RingTheory.Polynomial.Cyclotomic.Expand

/-!
# Habiro primes: the ideal `(p, Φ_{p^r}(q))` in `ℤ[q]`

Bean `qou-sz2a` asked for the "transverse Habiro-prime intersection" `(p, q - 1) = (Φ_{p^r}(q), p)`.
As an equality of ideals of `ℤ[q]` this is **false** except at `p^r = 2`. What is true:

* `cyclotomic_prime_pow_map_zmod`: modulo `p`, `Φ_{p^r}(q) = (q - 1)^{φ(p^r)}` with
  `φ(p^r) = p^r - p^{r-1}`;
* `span_p_cyclotomic_eq`: so `(p, Φ_{p^r}(q)) = (p, (q - 1)^{φ(p^r)})` in `ℤ[q]`;
* `sub_one_not_mem_span_p_pow`: for `k ≥ 2`, `q - 1 ∉ (p, (q - 1)^k)`;
* `span_p_cyclotomic_eq_span_p_sub_one_iff`: `(p, Φ_{p^r}(q)) = (p, q - 1)` iff `φ(p^r) = 1`,
  that is iff `p^r = 2`.

The two ideals have the same radical, `(p, q - 1)`, which is the maximal ideal at which the Habiro
prime `Φ_{p^r}` meets the prime `p`; the intersection is not transverse once `φ(p^r) ≥ 2`. Over `ℤ`
and `ZMod p` only; no field binder, no transcendental input.
-/

set_option autoImplicit false

namespace QOU.Core.HabiroPrimeCyclotomicIdeal

open Polynomial

variable (p : ℕ) [hp : Fact p.Prime]

/-- Modulo `p`, the `p^r`-th cyclotomic polynomial is `(X - 1)^{p^r - p^{r-1}}`. -/
theorem cyclotomic_prime_pow_map_zmod {r : ℕ} (hr : 0 < r) :
    (cyclotomic (p ^ r) ℤ).map (Int.castRingHom (ZMod p)) = (X - 1) ^ (p ^ r - p ^ (r - 1)) := by
  rw [map_cyclotomic_int]
  have h := cyclotomic_mul_prime_pow_eq (ZMod p) (p := p) (m := 1) hp.out.not_dvd_one hr
  rwa [mul_one, cyclotomic_one] at h

/-- The prime `p` divides `Φ_{p^r} - (X - 1)^{p^r - p^{r-1}}` in `ℤ[X]`. -/
theorem C_dvd_cyclotomic_sub {r : ℕ} (hr : 0 < r) :
    C (p : ℤ) ∣ cyclotomic (p ^ r) ℤ - (X - 1) ^ (p ^ r - p ^ (r - 1)) := by
  rw [C_dvd_iff_dvd_coeff]
  intro i
  have h0 : (cyclotomic (p ^ r) ℤ - (X - 1) ^ (p ^ r - p ^ (r - 1))).map
      (Int.castRingHom (ZMod p)) = 0 := by
    rw [Polynomial.map_sub, cyclotomic_prime_pow_map_zmod p hr, Polynomial.map_pow,
      Polynomial.map_sub, Polynomial.map_X, Polynomial.map_one, sub_self]
  have h := congrArg (fun f => f.coeff i) h0
  simp only [coeff_map, coeff_zero, eq_intCast] at h
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).1 h

/-- `(p, Φ_{p^r}(X)) = (p, (X - 1)^{p^r - p^{r-1}})` as ideals of `ℤ[X]`. -/
theorem span_p_cyclotomic_eq {r : ℕ} (hr : 0 < r) :
    Ideal.span {C (p : ℤ), cyclotomic (p ^ r) ℤ} =
      Ideal.span {C (p : ℤ), (X - 1) ^ (p ^ r - p ^ (r - 1))} := by
  obtain ⟨g, hg⟩ := C_dvd_cyclotomic_sub p hr
  apply le_antisymm
  · rw [Ideal.span_le]
    rintro x (rfl | rfl)
    · exact Ideal.subset_span (Set.mem_insert _ _)
    · rw [SetLike.mem_coe, Ideal.mem_span_pair]
      exact ⟨g, 1, by linear_combination -hg⟩
  · rw [Ideal.span_le]
    rintro x (rfl | rfl)
    · exact Ideal.subset_span (Set.mem_insert _ _)
    · rw [SetLike.mem_coe, Ideal.mem_span_pair]
      exact ⟨-g, 1, by linear_combination hg⟩

/-- For `k ≥ 2`, `X - 1 ∉ (p, (X - 1)^k)` in `ℤ[X]`: modulo `p` it would make `X - 1` a unit. -/
theorem sub_one_not_mem_span_p_pow {k : ℕ} (hk : 2 ≤ k) :
    (X - 1 : ℤ[X]) ∉ Ideal.span {C (p : ℤ), (X - 1) ^ k} := by
  rw [Ideal.mem_span_pair]
  rintro ⟨c, d, h⟩
  have hm := congrArg (Polynomial.map (Int.castRingHom (ZMod p))) h
  simp only [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_sub,
    Polynomial.map_X, Polynomial.map_one, eq_intCast, Polynomial.map_natCast,
    CharP.cast_eq_zero, Int.cast_natCast, mul_zero, zero_add] at hm
  set d' := d.map (Int.castRingHom (ZMod p))
  have hne : (X - 1 : (ZMod p)[X]) ≠ 0 := X_sub_C_ne_zero 1
  have hunit : (X - 1 : (ZMod p)[X]) * (d' * (X - 1) ^ (k - 2)) = 1 := by
    have hk' : k = (k - 2) + 1 + 1 := by omega
    apply mul_left_cancel₀ hne
    calc (X - 1 : (ZMod p)[X]) * ((X - 1) * (d' * (X - 1) ^ (k - 2)))
        = d' * (X - 1) ^ ((k - 2) + 1 + 1) := by ring
      _ = X - 1 := by rw [← hk']; exact hm
      _ = (X - 1) * 1 := (mul_one _).symm
  have hdeg := natDegree_eq_zero_of_isUnit (IsUnit.of_mul_eq_one (a := _) _ hunit)
  rw [← C_1, natDegree_X_sub_C] at hdeg
  exact one_ne_zero hdeg

/-- **The Habiro-prime intersection is transverse only at `p^r = 2`.** In `ℤ[X]`,
`(p, Φ_{p^r}(X)) = (p, X - 1)` if and only if `p^r - p^{r-1} = 1`. -/
theorem span_p_cyclotomic_eq_span_p_sub_one_iff {r : ℕ} (hr : 0 < r) :
    Ideal.span {C (p : ℤ), cyclotomic (p ^ r) ℤ} = Ideal.span {C (p : ℤ), X - 1} ↔
      p ^ r - p ^ (r - 1) = 1 := by
  rw [span_p_cyclotomic_eq p hr]
  constructor
  · intro h
    have hlt : p ^ (r - 1) < p ^ r := Nat.pow_lt_pow_right hp.out.one_lt (by omega)
    by_contra hne
    apply sub_one_not_mem_span_p_pow p (k := p ^ r - p ^ (r - 1)) (by omega)
    rw [h]
    exact Ideal.subset_span (Set.mem_insert_of_mem _ rfl)
  · intro h
    rw [h, pow_one]

/-- `p^r - p^{r-1} = 1` happens exactly at `p = 2`, `r = 1`. -/
theorem totient_prime_pow_eq_one_iff {r : ℕ} (hr : 0 < r) :
    p ^ r - p ^ (r - 1) = 1 ↔ p = 2 ∧ r = 1 := by
  have h2 := hp.out.two_le
  constructor
  · intro h
    obtain ⟨s, rfl⟩ : ∃ s, r = s + 1 := ⟨r - 1, by omega⟩
    simp only [Nat.add_sub_cancel, pow_succ] at h
    have hpos : 0 < p ^ s := Nat.pow_pos (by omega)
    have hmul : p ^ s * (p - 1) = 1 := by rw [Nat.mul_sub_one]; exact h
    have h1 := Nat.eq_one_of_mul_eq_one_right hmul
    have h3 := Nat.eq_one_of_mul_eq_one_left hmul
    refine ⟨by omega, ?_⟩
    rcases Nat.eq_zero_or_pos s with hs | hs
    · omega
    · have : p ≤ p ^ s := Nat.le_self_pow (by omega) p
      omega
  · rintro ⟨rfl, rfl⟩
    norm_num

end QOU.Core.HabiroPrimeCyclotomicIdeal
