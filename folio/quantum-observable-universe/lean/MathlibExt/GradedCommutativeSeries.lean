import Mathlib.Data.Int.Order.Units
import Mathlib.RingTheory.PowerSeries.NoZeroDivisors
import Mathlib.Tactic.LinearCombination

/-!
# The Hilbert series of a free graded-commutative algebra determines its generators

The free graded-commutative algebra on `p i` generators in each degree `i ≥ 1` is an exterior
algebra on the generators of odd degree tensored with a polynomial algebra on those of even degree.
Its Hilbert series is

  `∏_{i odd} (1 + Xⁱ)^{p i} / ∏_{i even} (1 - Xⁱ)^{p i}`.

`IsFreeSeries p φ N` says that `φ` agrees with this series up to degree `N`, with the denominator
cleared and with the generators of degree at most `N`, as the others do not matter in that range.

`IsFreeSeries.unique`: the series determines `p i` for `1 ≤ i ≤ N`.
-/

set_option autoImplicit false

namespace PowerSeries

open Finset

/-- `φ` agrees up to degree `N` with the Hilbert series of the free graded-commutative algebra on
`p i` generators in each degree `i ≥ 1`. -/
def IsFreeSeries (p : ℕ → ℕ) (φ : PowerSeries ℤ) (N : ℕ) : Prop :=
  ∀ n ≤ N, coeff n (φ * ∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ p i) =
    coeff n (∏ i ∈ Icc 1 N with ¬Even i, (1 + X ^ i) ^ p i)

section Unique

variable {R : Type*} [CommRing R]

/-- Agreement up to degree `N` is divisibility of the difference. -/
theorem forall_coeff_eq_iff {φ ψ : PowerSeries R} {N : ℕ} :
    (∀ n ≤ N, coeff n φ = coeff n ψ) ↔ X ^ (N + 1) ∣ φ - ψ := by
  simp only [X_pow_dvd_iff, map_sub, sub_eq_zero, Nat.lt_succ_iff]

theorem pow_expand (s : R) (a N : ℕ) (hN : 1 ≤ N) :
    (X ^ (N + 1) : PowerSeries R) ∣ (1 + C s * X ^ N) ^ a - (1 + C (a * s) * X ^ N) := by
  induction a with
  | zero => simp
  | succ a ih =>
    obtain ⟨c, hc⟩ := ih
    obtain ⟨M, rfl⟩ := Nat.exists_eq_add_of_le' hN
    refine ⟨c * (1 + C s * X ^ (M + 1)) + C (a * s) * C s * X ^ M, ?_⟩
    rw [pow_succ, Nat.cast_succ, add_mul, one_mul, map_add]
    linear_combination (1 + C s * X ^ (M + 1)) * hc

/-- The exponents in `∏ᵢ (1 + sᵢ Xⁱ)^{a i}` are determined by the product, degree by degree. -/
theorem exponents_unique {s : ℕ → ℤ} (hs : ∀ i, s i ≠ 0) {a b : ℕ → ℕ} (N : ℕ)
    (h : (X ^ (N + 1) : PowerSeries ℤ) ∣ ∏ i ∈ Icc 1 N, (1 + C (s i) * X ^ i) ^ a i -
      ∏ i ∈ Icc 1 N, (1 + C (s i) * X ^ i) ^ b i) : ∀ i ∈ Icc 1 N, a i = b i := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [prod_Icc_succ_top (by omega), prod_Icc_succ_top (by omega)] at h
    set A := ∏ i ∈ Icc 1 N, (1 + C (s i) * X ^ i) ^ a i with hA
    set B := ∏ i ∈ Icc 1 N, (1 + C (s i) * X ^ i) ^ b i with hB
    obtain ⟨c, hc⟩ := pow_expand (s (N + 1)) (a (N + 1)) (N + 1) (by omega)
    obtain ⟨d, hd⟩ := pow_expand (s (N + 1)) (b (N + 1)) (N + 1) (by omega)
    obtain ⟨e, he⟩ := h
    have key : ∀ i ∈ Icc 1 N, a i = b i := ih ⟨X * e
      - A * (C (a (N + 1) * s (N + 1)) + X * c) + B * (C (b (N + 1) * s (N + 1)) + X * d), by
        linear_combination he - A * hc + B * hd⟩
    have hAB : A = B := prod_congr rfl fun i hi => by rw [key i hi]
    rw [← hAB] at he
    have hA0 : constantCoeff A = 1 := by
      rw [hA, map_prod]
      refine prod_eq_one fun i hi => ?_
      have : i ≠ 0 := by have := mem_Icc.mp hi; omega
      simp [this]
    have hN : A * (C (a (N + 1) * s (N + 1)) - C (b (N + 1) * s (N + 1))) =
        X * (e - A * c + A * d) := by
      have hX : (X ^ (N + 1) : PowerSeries ℤ) ≠ 0 := pow_ne_zero _ X_ne_zero
      refine mul_left_cancel₀ hX ?_
      linear_combination he - A * hc + A * hd
    have h0 := congrArg (constantCoeff (R := ℤ)) hN
    simp only [map_mul, map_sub, hA0, one_mul, constantCoeff_C, constantCoeff_X, zero_mul] at h0
    have h1 : (a (N + 1) : ℤ) = b (N + 1) :=
      mul_right_cancel₀ (hs (N + 1)) (by linear_combination h0)
    intro i hi
    rcases Nat.lt_or_ge i (N + 1) with hlt | hge
    · exact key i (mem_Icc.mpr ⟨(mem_Icc.mp hi).1, by omega⟩)
    · obtain rfl : i = N + 1 := le_antisymm (mem_Icc.mp hi).2 hge
      exact_mod_cast h1

end Unique

/-- **The series determines the number of generators in each degree** `1 ≤ i ≤ N`. -/
theorem IsFreeSeries.unique {p q : ℕ → ℕ} {φ : PowerSeries ℤ} {N : ℕ} (hp : IsFreeSeries p φ N)
    (hq : IsFreeSeries q φ N) {i : ℕ} (h1 : 1 ≤ i) (hi : i ≤ N) : p i = q i := by
  let s : ℕ → ℤ := fun i => if Even i then -1 else 1
  have hs : ∀ i, s i ≠ 0 := fun i => by dsimp only [s]; split_ifs <;> decide
  have split : ∀ p q : ℕ → ℕ, (∏ i ∈ Icc 1 N with ¬Even i, (1 + X ^ i) ^ p i) *
      ∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ q i =
        (∏ i ∈ Icc 1 N, (1 + C (s i) * X ^ i) ^ (if Even i then q i else p i) :
          PowerSeries ℤ) := fun p q => by
    rw [← prod_filter_mul_prod_filter_not (Icc 1 N) (fun i => Even i), mul_comm]
    refine congrArg₂ _ (prod_congr rfl fun i hi => ?_) (prod_congr rfl fun i hi => ?_)
    · rw [if_pos (mem_filter.mp hi).2]
      simp only [s, if_pos (mem_filter.mp hi).2, map_neg, map_one]
      rw [neg_one_mul, ← sub_eq_add_neg]
    · rw [if_neg (mem_filter.mp hi).2]
      simp only [s, if_neg (mem_filter.mp hi).2, map_one, one_mul]
  obtain ⟨c, hc⟩ := forall_coeff_eq_iff.mp hp
  obtain ⟨d, hd⟩ := forall_coeff_eq_iff.mp hq
  have h := exponents_unique hs (a := fun i => if Even i then q i else p i)
    (b := fun i => if Even i then p i else q i) N (by
      rw [← split p q, ← split q p]
      refine ⟨d * (∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ p i) -
        c * ∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ q i, ?_⟩
      linear_combination (∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ p i) * hd -
        (∏ i ∈ Icc 1 N with Even i, (1 - X ^ i) ^ q i) * hc) i (mem_Icc.mpr ⟨h1, hi⟩)
  (try dsimp only at h)
  split_ifs at h
  · exact h.symm
  · exact h

end PowerSeries
