/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Tactic

/-!
# A positive Markov trace has a whole-number rank

Bean `qou-6gf9`. Audit: `docs/audits/2026-12-26-mu-p-scale-and-grading.md`.

A Markov trace on the tower of Hecke algebras has one parameter `a` (`a = q^N` at rank `N`). Up to
a positive factor its weight on the one-column shape with `k` boxes is `∏_{j<k} (a q⁻ʲ − a⁻¹ qʲ)`.
If the trace is positive on every level, all these products are nonnegative. For `q > 1` the factors
become negative in the end, so one of them has to vanish: `a = q^N` for a natural number `N`.
There is no positive Markov trace of fractional rank between two whole ones.

* `exists_factor_zero`: nonnegative partial products and one negative factor force a zero factor.
* `rank_integral`: in the case above, `a = q^N`.
* `natCast_le_qSeq`: the quantum integer `[N]`, given by `u₀ = 0, u₁ = 1, u_{n+2} = s u_{n+1} − u_n`
  with `s = q + q⁻¹ ≥ 2`, is at least `N`. So `[N]² ≥ 4` once `N ≥ 2` (`four_le_qSeq_sq`), which is
  the hypothesis of `MuPProtonWordShift.proton_word_shift_ge`.

The existence of a negative factor is a hypothesis: over an archimedean ordered ring with `q > 1` it
always holds. The weight formula itself is Wenzl's and is not proved here. No measured value is used.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PositiveMarkovRank

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- If all partial products of `f` are nonnegative and some factor is negative, some factor is
zero. -/
theorem exists_factor_zero {f : ℕ → R} (hprod : ∀ k, 0 ≤ ∏ j ∈ Finset.range k, f j)
    (hneg : ∃ m, f m < 0) : ∃ N, f N = 0 := by
  classical
  by_contra hne
  push_neg at hne
  have hpos : 0 < ∏ j ∈ Finset.range (Nat.find hneg), f j := by
    refine Finset.prod_pos fun j hj => ?_
    have hj' := Nat.find_min hneg (Finset.mem_range.1 hj)
    exact lt_of_le_of_ne (not_lt.1 hj') (hne j).symm
  have h := hprod (Nat.find hneg + 1)
  rw [Finset.prod_range_succ] at h
  exact absurd h (not_le.2 (mul_neg_of_pos_of_neg hpos (Nat.find_spec hneg)))

/-- **A positive Markov trace has a whole-number rank.** -/
theorem rank_integral {q qi a ai : R} (hq0 : 0 < q) (hq : q * qi = 1) (ha0 : 0 < a)
    (ha : a * ai = 1)
    (hprod : ∀ k, 0 ≤ ∏ j ∈ Finset.range k, (a * qi ^ j - ai * q ^ j))
    (hneg : ∃ m, a * qi ^ m - ai * q ^ m < 0) : ∃ N : ℕ, a = q ^ N := by
  obtain ⟨N, hN⟩ := exists_factor_zero hprod hneg
  refine ⟨N, ?_⟩
  have hqN : q ^ N * qi ^ N = 1 := by rw [← mul_pow, hq, one_pow]
  have hsq : a ^ 2 = (q ^ N) ^ 2 := by
    linear_combination (a * q ^ N) * hN - a ^ 2 * hqN + (q ^ N) ^ 2 * ha
  exact (pow_left_inj₀ ha0.le (pow_pos hq0 N).le two_ne_zero).1 hsq

/-- Quantum integers by their recursion, `s = q + q⁻¹`. -/
def qSeq (s : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => s * qSeq s (n + 1) - qSeq s n

/-- `[N] ≥ N` when `s ≥ 2`; the steps are at least `1`. -/
theorem natCast_le_qSeq {s : R} (hs : 2 ≤ s) (n : ℕ) :
    (n : R) ≤ qSeq s n ∧ qSeq s n + 1 ≤ qSeq s (n + 1) := by
  induction n with
  | zero => simp [qSeq]
  | succ n ih =>
    obtain ⟨h1, h2⟩ := ih
    have h3 : ((n + 1 : ℕ) : R) ≤ qSeq s (n + 1) := by push_cast; linarith
    have h0 : 0 ≤ qSeq s (n + 1) := le_trans (Nat.cast_nonneg _) h3
    refine ⟨h3, ?_⟩
    have h4 : 2 * qSeq s (n + 1) ≤ s * qSeq s (n + 1) := mul_le_mul_of_nonneg_right hs h0
    change qSeq s (n + 1) + 1 ≤ s * qSeq s (n + 1) - qSeq s n
    linarith

/-- `[N]² ≥ 4` for every rank `N ≥ 2`. -/
theorem four_le_qSeq_sq {s : R} (hs : 2 ≤ s) {N : ℕ} (hN : 2 ≤ N) : 4 ≤ qSeq s N ^ 2 := by
  have h2 : (2 : R) ≤ qSeq s N := le_trans (by exact_mod_cast hN) (natCast_le_qSeq hs N).1
  nlinarith

/-- The hypotheses of `exists_factor_zero` are met by `f j = 2 − j` over `ℤ` with zero at `2`. -/
example : (2 : ℤ) - 3 < 0 ∧ (2 : ℤ) - 2 = 0 := by norm_num

end QOU.BraidKnot.PositiveMarkovRank
