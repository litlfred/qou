import HeckeTemperleyLieb.BorromeanColouredJones
import MathlibExt.KashaevJones.ColouredJones

/-!
# The Borromean rings at the root of unity

`borJones A N` is the coloured Jones polynomial of the Borromean rings, normalised to be `1` on the unknot
(`bor_chebyshevS`). Here:

* `borJones_unique`: over `ℤ[A, A⁻¹]` it is the only element with that property, so it is *the* normalised polynomial;
* `borJones_root`: at `A^{2N} = -1` (`a^N = -1`, `a = A²`) the `i`-th summand `t_i` satisfies, with `{k} = a^k - a^{-k}` and
  `{k}! = {1}⋯{k}`, `t_i = 0` when `2i+1 < N` (if `{N-1-i}!` is not a zero divisor), and
  `t_i ({N-1-i}! {2i+1-N}!)² = {i}!⁶` when `N ≤ 2i+1`.

Everything is over a commutative ring.

-- Ref: [habiro2000] §7
-/

set_option autoImplicit false

open Polynomial Finset MathlibExt.KashaevJones

namespace QOU.HeckeTemperleyLieb.TLRect

universe u

section Naturality

variable {K L : Type*} [CommRing K] [CommRing L] (f : K →+* L) (A : Kˣ)

theorem map_aInt (n : ℕ) : f (aInt A n) = aInt (Units.map f.toMonoidHom A) n := by
  simp only [aInt, map_sum, map_mul, map_pow]; rfl

theorem map_sBinom' (n k : ℕ) : f (sBinom A n k) = sBinom (Units.map f.toMonoidHom A) n k := by
  rw [sBinom, sBinom, QuantumWeight.map_qBinom, map_pow]

theorem map_aFact (n : ℕ) : f (aFact A n) = aFact (Units.map f.toMonoidHom A) n := by
  simp only [aFact, map_prod, map_aInt]

theorem map_borJones (N : ℕ) : f (borJones A N) = borJones (Units.map f.toMonoidHom A) N := by
  simp only [borJones, map_sum, map_mul, map_pow, map_neg, map_one, map_sub, map_prod, map_aInt, map_aFact, map_sBinom']; rfl

end Naturality

section Unique

open LaurentPolynomial in
/-- `[n] ≠ 0` in `ℤ[A, A⁻¹]` for `n ≥ 1`. -/
theorem aInt_tU_ne_zero (n : ℕ) : aInt tU (n + 1) ≠ 0 := fun h => by
  have h1 := congrArg (LaurentPolynomial.eval₂ (RingHom.id ℤ) (1 : ℤˣ)) h
  rw [map_aInt, map_zero, show Units.map (LaurentPolynomial.eval₂ (RingHom.id ℤ) (1 : ℤˣ)).toMonoidHom tU = 1 from
    Units.ext ((LaurentPolynomial.eval₂_T _ _ 1).trans (by simp))] at h1
  simp [aInt] at h1
  omega

/-- **`borJones` is the normalised coloured Jones polynomial**: over `ℤ[A, A⁻¹]` it is the only element whose product with the
bracket of the unknot of colour `d + 1` is the bracket of the Borromean rings of that colour. -/
theorem borJones_unique {δ : LaurentPolynomial ℤ} (hδ : δ = -((tU : LaurentPolynomial ℤ) ^ 2 + ((tU⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) ^ 2))
    (d : ℕ) (J : LaurentPolynomial ℤ) :
    bor tU hδ (Chebyshev.S _ d) (Chebyshev.S _ d) (Chebyshev.S _ d) = (Chebyshev.S _ d).eval δ * J ↔ J = borJones tU (d + 1) := by
  rw [bor_chebyshevS, eval_chebyshevS tU hδ]
  refine ⟨fun h => (mul_left_cancel₀ (mul_ne_zero (pow_ne_zero _ (neg_ne_zero.2 one_ne_zero)) (aInt_tU_ne_zero d)) h).symm, fun h => by rw [h]⟩

/-- The normalised coloured Jones polynomial of the Borromean rings exists and is unique, for every colour. -/
theorem borJones_existsUnique {δ : LaurentPolynomial ℤ} (hδ : δ = -((tU : LaurentPolynomial ℤ) ^ 2 + ((tU⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) ^ 2))
    (d : ℕ) : ∃! J : LaurentPolynomial ℤ,
      bor tU hδ (Chebyshev.S _ d) (Chebyshev.S _ d) (Chebyshev.S _ d) = (Chebyshev.S _ d).eval δ * J :=
  ⟨borJones tU (d + 1), (borJones_unique hδ d _).2 rfl, fun J h => (borJones_unique hδ d J).1 h⟩

end Unique

section Root

theorem pow_mul_prod_range {K : Type*} [CommRing K] (c : K) (n : ℕ) (f : ℕ → K) :
    c ^ n * ∏ j ∈ range n, f j = ∏ j ∈ range n, c * f j := by rw [prod_mul_distrib, prod_const, card_range]

variable {K : Type*} [CommRing K] (A : Kˣ)

/-- `{k} = a^k - a^{-k}`, `a = A²`. -/
def brA (k : ℕ) : K := (A : K) ^ (2 * k) - ((A⁻¹ : Kˣ) : K) ^ (2 * k)

/-- `{k}! = {1}⋯{k}`. -/
def brFact (k : ℕ) : K := ∏ j ∈ range k, brA A (j + 1)

theorem brA_eq (k : ℕ) : brA A k = ((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) * aInt A k := brace_eq A k

theorem brFact_eq (k : ℕ) : brFact A k = ((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) ^ k * aFact A k := by
  simp only [brFact, brA_eq, prod_mul_distrib, prod_const, card_range, aFact]

/-- The `i`-th summand of `borJones A N`. -/
def borTerm (N i : ℕ) : K := (-1) ^ i * sBinom A (N + i) (2 * i + 1) ^ 2 * (brFact A i ^ 2 *
    ∏ j ∈ range i, (brA A (N + (j + 1)) * brA A (N - (j + 1))))

theorem borJones_eq_sum (N : ℕ) : borJones A N = ∑ i ∈ range N, borTerm A N i := by
  refine sum_congr rfl fun i _ => ?_
  have h : ∏ j ∈ range i, (brA A (N + (j + 1)) * brA A (N - (j + 1))) = ((A : K) ^ 2 - ((A⁻¹ : Kˣ) : K) ^ 2) ^ (2 * i) *
      ∏ j ∈ range i, (aInt A (N + (j + 1)) * aInt A (N - (j + 1))) := by
    rw [pow_mul, pow_mul_prod_range]
    exact prod_congr rfl fun j _ => by rw [brA_eq, brA_eq]; ring
  rw [borTerm, h, brFact_eq, show 4 * i = i + i + 2 * i by ring, pow_add, pow_add]; ring

/-- `[n choose k] {k}! = {n}{n-1}⋯{n-k+1}`. -/
theorem sBinom_mul_brFact {n k : ℕ} (h : k ≤ n) : sBinom A n k * brFact A k = ∏ t ∈ range k, brA A (n - t) := by
  simp only [brA_eq, prod_mul_distrib, prod_const, card_range]
  rw [← sBinom_mul_aFact A h, brFact_eq]; ring

variable {A} {N : ℕ} (hA : (A : K) ^ (2 * N) = -1)
include hA

theorem inv_root : ((A⁻¹ : Kˣ) : K) ^ (2 * N) = -1 := by
  have := pow_mul_inv_pow A (2 * N)
  rw [hA] at this; linear_combination -this

theorem brA_add (k : ℕ) : brA A (N + k) = -brA A k := by
  rw [brA, brA, mul_add, pow_add, pow_add, hA, inv_root hA]; ring

theorem brA_sub {k : ℕ} (h : k ≤ N) : brA A (N - k) = brA A k := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
  have h1 := hA
  have h2 := inv_root hA
  have h3 := pow_mul_inv_pow A (2 * k)
  rw [mul_add, pow_add] at h1 h2
  rw [Nat.add_sub_cancel_left, brA, brA]
  linear_combination ((A⁻¹ : Kˣ) : K) ^ (2 * k) * h1 - (A : K) ^ (2 * k) * h2 - ((A : K) ^ (2 * m) - ((A⁻¹ : Kˣ) : K) ^ (2 * m)) * h3

theorem borTerm_root {i : ℕ} (hi : i < N) : borTerm A N i = sBinom A (N + i) (N - 1 - i) ^ 2 * brFact A i ^ 4 := by
  have h : ∏ j ∈ range i, (brA A (N + (j + 1)) * brA A (N - (j + 1))) = (-1) ^ i * brFact A i ^ 2 := by
    rw [prod_mul_distrib, sq, brFact, ← mul_assoc]
    congr 1
    · rw [pow_mul_prod_range]
      exact prod_congr rfl fun j _ => by rw [brA_add hA]; ring
    · exact prod_congr rfl fun j hj => brA_sub hA (by have := mem_range.1 hj; omega)
  have h1 : ((-1 : K) ^ i) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]
  have h2 : sBinom A (N + i) (2 * i + 1) = sBinom A (N + i) (N - 1 - i) :=
    QuantumWeight.qBinom_symm _ _ _ _ (by omega)
  rw [borTerm, h, h2]
  linear_combination sBinom A (N + i) (N - 1 - i) ^ 2 * brFact A i ^ 4 * h1

/-- **The summands below the middle vanish at the root of unity.** -/
theorem borTerm_root_low {i : ℕ} (hi : 2 * i + 1 < N) (hreg : IsRegular (brFact A (N - 1 - i))) : borTerm A N i = 0 := by
  have h0 : brA A N = 0 := by rw [brA, hA, inv_root hA, sub_self]
  have h := sBinom_mul_brFact A (by omega : N - 1 - i ≤ N + i)
  rw [prod_eq_zero (i := i) (mem_range.2 (by omega)) (by rw [Nat.add_sub_cancel, h0])] at h
  have h1 : sBinom A (N + i) (N - 1 - i) = 0 := hreg.right (h.trans (zero_mul _).symm)
  rw [borTerm_root hA (by omega), h1]; ring

omit hA in
theorem brFact_desc (i : ℕ) : ∀ m ≤ i, (∏ t ∈ range m, brA A (i - t)) * brFact A (i - m) = brFact A i := by
  intro m
  induction m with
  | zero => simp
  | succ m ih =>
    intro hm
    rw [← ih (by omega), prod_range_succ, show i - m = i - (m + 1) + 1 by omega, brFact, brFact, prod_range_succ]; ring

/-- **The summands from the middle on, at the root of unity.** -/
theorem borTerm_root_high {i : ℕ} (hi : i < N) (h2 : N ≤ 2 * i + 1) :
    borTerm A N i * (brFact A (N - 1 - i) * brFact A (2 * i + 1 - N)) ^ 2 = brFact A i ^ 6 := by
  have h := sBinom_mul_brFact A (by omega : N - 1 - i ≤ N + i)
  have h3 : ∏ t ∈ range (N - 1 - i), brA A (N + i - t) = (-1) ^ (N - 1 - i) * ∏ t ∈ range (N - 1 - i), brA A (i - t) := by
    rw [pow_mul_prod_range]
    refine prod_congr rfl fun t ht => ?_
    have := mem_range.1 ht
    rw [show N + i - t = N + (i - t) by omega, brA_add hA]; ring
  have h4 := brFact_desc (A := A) i (N - 1 - i) (by omega)
  rw [show i - (N - 1 - i) = 2 * i + 1 - N by omega] at h4
  have h5 : ((-1 : K) ^ (N - 1 - i)) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul, neg_one_sq, one_pow]
  rw [borTerm_root hA hi]
  calc _ = (sBinom A (N + i) (N - 1 - i) * brFact A (N - 1 - i)) ^ 2 * brFact A (2 * i + 1 - N) ^ 2 * brFact A i ^ 4 := by ring
    _ = ((-1 : K) ^ (N - 1 - i)) ^ 2 * ((∏ t ∈ range (N - 1 - i), brA A (i - t)) * brFact A (2 * i + 1 - N)) ^ 2 * brFact A i ^ 4 := by
      rw [h, h3]; ring
    _ = _ := by rw [h5, h4]; ring

end Root

end QOU.HeckeTemperleyLieb.TLRect
