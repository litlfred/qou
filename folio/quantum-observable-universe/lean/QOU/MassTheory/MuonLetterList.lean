/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.RingTheory.Algebraic.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# The form of the muon law fixes the letters that dress the muon

A state `A` is dressed freely by letters of positive integer weights `a₁, …, a_d`, a letter of weight `a` being `a` steps of the shift, when
`(1 − s^a₁) ⋯ (1 − s^a_d) A = B`. For an additive mass in which one step weighs `p` this gives `∏ (1 − p^aᵢ) · m A = m B`.

* `row_letters`: that equation.
* `letters_iff`: `∏ (1 − X^aᵢ) = (1 − X)²` exactly for two letters of weight one. So the law `(1 − p)² m A = m B`, as an identity in `p`, is
  the same as: two letters, each of one step.
* `letters_of_transcendental`: for a `p` that satisfies no integer polynomial equation, one value of `p` is enough.
* `no_cutoff`: no finite list of states, whatever their weights, has the sum `(1 − X)⁻²`. So the law also excludes a last letter.
* `loop_weight_factor`: letters of weights `n − 1` and `n + 1`, which is the loop value of a letter with `n` steps, have the factor
  `(1 − p)²` times two sums with `n − 1` and `n + 1` terms. The double zero at `p = 1` stays and its coefficient `n² − 1` is never one.

* `law_form_fixes_letters`: these statements in one theorem.

No measured value enters.
-/

namespace QOU.MassTheory.MuonLetterList

open Polynomial

section Row

variable {M R : Type*} [AddCommGroup M] [CommRing R]

/-- The factor of a list of letters. -/
def factor (p : R) (l : List ℕ) : R := (l.map fun a => 1 - p ^ a).prod

/-- Divide out the letters one after the other. -/
def undress (s : M →+ M) : List ℕ → M → M
  | [], x => x
  | a :: l, x => undress s l (x - (s^[a]) x)

theorem mass_iterate (s : M →+ M) (m : M →+ R) {p : R} (hs : ∀ x, m (s x) = p * m x) (a : ℕ) (x : M) : m ((s^[a]) x) = p ^ a * m x := by
  induction a generalizing x with
  | zero => simp
  | succ a ih => rw [Function.iterate_succ_apply, ih, hs, pow_succ, mul_assoc]

/-- **The row of a list of letters.** -/
theorem row_letters (s : M →+ M) (m : M →+ R) {p : R} (hs : ∀ x, m (s x) = p * m x) (l : List ℕ) (A : M) :
    factor p l * m A = m (undress s l A) := by
  induction l generalizing A with
  | nil => simp [factor, undress]
  | cons a l ih =>
    rw [undress, ← ih, map_sub, mass_iterate s m hs]
    simp only [factor, List.map_cons, List.prod_cons]
    ring

end Row

/-- The product of a list of letters has the sum of their weights as degree. -/
theorem natDegree_factor (l : List ℕ) (h : ∀ a ∈ l, 0 < a) : (factor (X : ℤ[X]) l).natDegree = l.sum ∧ factor (X : ℤ[X]) l ≠ 0 := by
  induction l with
  | nil => simp [factor]
  | cons a l ih =>
    obtain ⟨h1, h2⟩ := ih fun b hb => h b (List.mem_cons_of_mem _ hb)
    have ha : 0 < a := h a List.mem_cons_self
    have hd : (1 - X ^ a : ℤ[X]).natDegree = a := by
      rw [← natDegree_neg, neg_sub, ← C_1, natDegree_X_pow_sub_C]
    have hne : (1 - X ^ a : ℤ[X]) ≠ 0 := by
      intro h0; rw [h0, natDegree_zero] at hd; omega
    have hf : factor (X : ℤ[X]) (a :: l) = (1 - X ^ a) * factor X l := by simp [factor]
    rw [hf, natDegree_mul hne h2, hd, h1, List.sum_cons]
    exact ⟨rfl, mul_ne_zero hne h2⟩

/-- **The form of the law fixes the letters.** -/
theorem letters_iff (l : List ℕ) (h : ∀ a ∈ l, 0 < a) : factor (X : ℤ[X]) l = (1 - X) ^ 2 ↔ l = [1, 1] := by
  constructor
  · intro e
    have hd := (natDegree_factor l h).1
    have h11 := (natDegree_factor [1, 1] (by simp)).1
    have e11 : factor (X : ℤ[X]) [1, 1] = (1 - X) ^ 2 := by simp [factor, pow_two]
    rw [e, ← e11, h11] at hd
    match l, h, e, hd with
    | [], _, _, hd => simp at hd
    | [a], _, e, hd =>
      have ha : a = 2 := by simpa using hd.symm
      subst ha
      have := congrArg (eval (-1)) e
      norm_num [factor] at this
    | [a, b], h, _, hd =>
      have h1 := h a (by simp)
      have h2 := h b (by simp)
      simp only [List.sum_cons, List.sum_nil] at hd
      have : a = 1 := by omega
      have : b = 1 := by omega
      subst_vars; rfl
    | a :: b :: c :: l, h, _, hd =>
      have h1 := h a (by simp)
      have h2 := h b (by simp)
      have h3 := h c (by simp)
      simp only [List.sum_cons, List.sum_nil] at hd
      omega
  · rintro rfl; simp [factor, pow_two]

/-- At a value with no integer polynomial equation the law at that one value is enough. -/
theorem letters_of_transcendental {R : Type*} [CommRing R] {p : R} (hp : Transcendental ℤ p) (l : List ℕ) (h : ∀ a ∈ l, 0 < a)
    (e : factor p l = (1 - p) ^ 2) : l = [1, 1] := by
  refine (letters_iff l h).1 (transcendental_iff_injective.1 hp ?_)
  have : ∀ k : List ℕ, aeval p (factor (X : ℤ[X]) k) = factor p k := by
    intro k
    induction k with
    | nil => simp [factor]
    | cons a k ih => simpa [factor] using congrArg ((1 - p ^ a) * ·) ih
  rw [this, e]; simp

/-- **No last letter.** A finite sum over states is a polynomial, and no polynomial inverts `(1 − X)²`. -/
theorem no_cutoff {R : Type*} [CommRing R] [Nontrivial R] (f : R[X]) : (1 - X) ^ 2 * f ≠ 1 := by
  intro h
  simpa using congrArg (eval 1) h

/-- **The loop value of a letter with `n` steps.** -/
theorem loop_weight_factor {R : Type*} [CommRing R] {q u : R} (h : q * u = 1) (n : ℕ) :
    1 - (q + u) * u ^ (n + 1) + (u ^ (n + 1)) ^ 2 =
      (1 - u) ^ 2 * ((∑ i ∈ Finset.range n, u ^ i) * ∑ i ∈ Finset.range (n + 2), u ^ i) := by
  have h1 := mul_neg_geom_sum u n
  have h2 := mul_neg_geom_sum u (n + 2)
  calc _ = (1 - u ^ n) * (1 - u ^ (n + 2)) := by linear_combination (-u ^ n) * h
    _ = _ := by rw [← h1, ← h2]; ring

/-- Its coefficient at `u = 1` is `n (n + 2)`, which is never one. -/
theorem loop_coefficient_ne_one (n : ℕ) : n * (n + 2) ≠ 1 := by
  rcases n with _ | n
  · simp
  · intro h; have := Nat.eq_one_of_mul_eq_one_left h; omega

universe u v

/-- **The form of the law fixes the letters**, the five items of `prop:muon-law-form-fixes-letters`. -/
theorem law_form_fixes_letters :
    (∀ (M : Type u) (R : Type v) [AddCommGroup M] [CommRing R] (s : M →+ M) (m : M →+ R) (p : R), (∀ x, m (s x) = p * m x) →
      ∀ (l : List ℕ) (A : M), factor p l * m A = m (undress s l A)) ∧
    (∀ l : List ℕ, (∀ a ∈ l, 0 < a) → (factor (X : ℤ[X]) l = (1 - X) ^ 2 ↔ l = [1, 1])) ∧
    (∀ (R : Type v) [CommRing R] (p : R), Transcendental ℤ p → ∀ l : List ℕ, (∀ a ∈ l, 0 < a) → factor p l = (1 - p) ^ 2 → l = [1, 1]) ∧
    (∀ (R : Type v) [CommRing R] [Nontrivial R] (f : R[X]), (1 - X) ^ 2 * f ≠ 1) ∧
    (∀ (R : Type v) [CommRing R] (q u : R), q * u = 1 → ∀ n : ℕ, 1 - (q + u) * u ^ (n + 1) + (u ^ (n + 1)) ^ 2 =
      (1 - u ^ n) * (1 - u ^ (n + 2))) :=
  ⟨fun _ _ _ _ s m _ hs l A => row_letters s m hs l A, letters_iff, fun _ _ _ hp l h e => letters_of_transcendental hp l h e,
   fun _ _ _ f => no_cutoff f, fun _ _ q u h n => by linear_combination (-u ^ n) * h⟩

end QOU.MassTheory.MuonLetterList
