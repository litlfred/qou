/-
Copyright (c) 2026 Carl Leitner. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Data.Set.Finite.Lattice

/-!
# Lacunary sequences satisfy no holonomic or q-holonomic recurrence

Owner, 2026-12-04 (Carl): "can we show how knot volumes behave differently than Liouville
type?" This file gives the algebraic contrast. Knot towers are **q-holonomic**: the coloured
Jones polynomials `J_N(K; q)` of a knot satisfy a linear recurrence in `N` whose coefficients
are polynomials in `q` and `q^N` (Garoufalidis–Lê, *Geom. Topol.* 9 (2005), cited, not
formalised here). Liouville-type encodings are **lacunary**: a `1` followed by arbitrarily
long runs of `0`, arbitrarily late. Lacunary sequences satisfy no such recurrence.

* `lead_vanishes`: if a lacunary sequence satisfies `Σ_{j ≤ d} c n j · x (n + j) = 0`, then
  `c a 0 = 0` for arbitrarily large `a`. Any commutative ring.
* `not_qHolonomic`: over any commutative ring `R`, no recurrence with coefficients
  `c n j = P_j(q, q^n)` (`P_j ∈ R[q][Y]`, `P_0 ≠ 0`). The key fact is `eval_X_pow_ne_zero`:
  a nonzero `P(q, Y)` stays nonzero at `Y = q^a` once `a` exceeds every `q`-degree.
* `not_holonomic`: over a characteristic-zero domain, no recurrence with coefficients
  `c n j = p_j(n)` (`p_0 ≠ 0`; P-recursive). In characteristic `p₁` this fails (`n^{p₁} − n`
  kills every integer), so the polynomial-in-`n` version needs characteristic zero, while the
  q-version holds over `ℤ/2^N` and `𝔽₂`.

With `x` the change-point indicator of a decision procedure (QLiouville), P ≠ NP makes `x`
lacunary, hence not q-holonomic; the knot side is q-holonomic. Whether `Vol(4₁)` itself has
bounded irrationality exponent is open and is not claimed. Notation: `q` is the deformation
parameter; primes are `p₁, p₂`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.LacunaryRecurrence

open Polynomial

variable {A : Type*} [CommRing A]

/-- A sequence with arbitrarily late `1`s followed by arbitrarily long runs of `0`. -/
def SeqLacunary (x : ℕ → A) : Prop :=
  ∀ N d : ℕ, ∃ a, N ≤ a ∧ x a = 1 ∧ ∀ m, a < m → m ≤ a + d → x m = 0

/-- `x` satisfies the order-`d` linear recurrence with coefficients `c n j`. -/
def SatisfiesRec (x : ℕ → A) (d : ℕ) (c : ℕ → ℕ → A) : Prop :=
  ∀ n, ∑ j ∈ Finset.range (d + 1), c n j * x (n + j) = 0

/-- Along a lacunary sequence, the trailing coefficient of any recurrence vanishes at
arbitrarily large indices. -/
theorem lead_vanishes {x : ℕ → A} (hx : SeqLacunary x) {d : ℕ} {c : ℕ → ℕ → A}
    (hr : SatisfiesRec x d c) : ∀ N, ∃ a, N ≤ a ∧ c a 0 = 0 := by
  intro N
  obtain ⟨a, ha, h1, h0⟩ := hx N d
  refine ⟨a, ha, ?_⟩
  have h := hr a
  rw [Finset.sum_eq_single 0] at h
  · simpa [h1] using h
  · intro j hj hj0
    rw [Finset.mem_range] at hj
    rw [h0 (a + j) (by omega) (by omega), mul_zero]
  · intro h; simp at h

section qHolonomic

variable {R : Type*} [CommRing R]

/-- A nonzero `P(q, Y) ∈ R[q][Y]` stays nonzero at `Y = q^a` for all large `a`. -/
theorem eval_X_pow_ne_zero (P : Polynomial (Polynomial R)) (hP : P ≠ 0) :
    ∃ M, ∀ a, M ≤ a → P.eval (X ^ a) ≠ 0 := by
  classical
  refine ⟨(Finset.range (P.natDegree + 1)).sup (fun j => (P.coeff j).natDegree) + 1,
    fun a ha h0 => ?_⟩
  set t := P.natDegree with ht
  have key : (P.eval (X ^ a)).coeff ((P.coeff t).natDegree + a * t) =
      (P.coeff t).leadingCoeff := by
    rw [Polynomial.eval_eq_sum_range, Polynomial.finset_sum_coeff, Finset.sum_eq_single t]
    · rw [← pow_mul, Polynomial.coeff_mul_X_pow]; rfl
    · intro j hj hjt
      rw [Finset.mem_range] at hj
      have hjt' : j < t := lt_of_le_of_ne (Nat.lt_succ_iff.mp hj) hjt
      have hdeg : (P.coeff j).natDegree ≤
          (Finset.range (t + 1)).sup (fun j => (P.coeff j).natDegree) :=
        Finset.le_sup (f := fun j => (P.coeff j).natDegree) (Finset.mem_range.mpr hj)
      have e1 : a * t = a * j + a * (t - j) := by rw [← mul_add]; congr 1; omega
      have e2 : a ≤ a * (t - j) := Nat.le_mul_of_pos_right a (by omega)
      rw [← pow_mul, Polynomial.coeff_mul_X_pow']
      split_ifs with hle
      · apply Polynomial.coeff_eq_zero_of_natDegree_lt
        omega
      · rfl
    · intro h; exact absurd (Finset.mem_range.mpr (Nat.lt_succ_self t)) h
  rw [h0, Polynomial.coeff_zero] at key
  have hlc : P.coeff t ≠ 0 := by
    rw [ht]; exact Polynomial.leadingCoeff_ne_zero.mpr hP
  exact hlc (Polynomial.leadingCoeff_eq_zero.mp key.symm)

/-- **Lacunary ⇒ not q-holonomic**, over any commutative ring: no recurrence whose
coefficients are `P_j(q, q^n)` with `P_0 ≠ 0`. -/
theorem not_qHolonomic {x : ℕ → Polynomial R} (hx : SeqLacunary x) (d : ℕ)
    (P : ℕ → Polynomial (Polynomial R)) (hP : P 0 ≠ 0) :
    ¬ SatisfiesRec x d (fun n j => (P j).eval (X ^ n)) := by
  intro hr
  obtain ⟨M, hM⟩ := eval_X_pow_ne_zero (P 0) hP
  obtain ⟨a, ha, h⟩ := lead_vanishes hx hr M
  exact hM a ha h

end qHolonomic

section holonomic

variable [IsDomain A] [CharZero A]

/-- **Lacunary ⇒ not holonomic (P-recursive)**, over a characteristic-zero domain: no
recurrence whose coefficients are polynomials `p_j(n)` with `p_0 ≠ 0`. -/
theorem not_holonomic {x : ℕ → A} (hx : SeqLacunary x) (d : ℕ)
    (p : ℕ → Polynomial A) (hp : p 0 ≠ 0) :
    ¬ SatisfiesRec x d (fun n j => (p j).eval (n : A)) := by
  intro hr
  apply hp
  apply Polynomial.eq_zero_of_infinite_isRoot
  have hS : {a : ℕ | (p 0).eval (a : A) = 0}.Infinite := by
    apply Set.infinite_of_not_bddAbove
    rintro ⟨B, hB⟩
    obtain ⟨a, ha, h⟩ := lead_vanishes hx hr (B + 1)
    have := hB h
    omega
  refine Set.Infinite.mono ?_ (hS.image (Nat.cast_injective.injOn))
  rintro _ ⟨a, ha, rfl⟩
  exact ha

end holonomic

end QOU.Core.LacunaryRecurrence
