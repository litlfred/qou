import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.FinCases

/-!
# Jacobian criterion for Bring's complete intersection

Bean `qou-jtei`; audit `docs/audits/2026-12-03-nine-gap-external-review.md`.

Bring's curve is `p₁ = p₂ = p₃ = 0` in `ℙ⁴`, `p_k = Σᵢ xᵢᵏ`. Its Jacobian has rows
`(1,…,1)`, `(2xᵢ)`, `(3xᵢ²)`, so each `3 × 3` minor on columns `i, j, k` is
`6 · (x_j − x_i)(x_k − x_i)(x_k − x_j)` (`jacMinor_eq`).

Over a field in which `2, 3, 5` are nonzero, a point of `V(p₁, p₂)` at which every minor
vanishes is the zero vector (`eq_zero_of_minors`). So the projective curve has no singular point;
`p₃` is not even needed for this step. In characteristic 5 the conclusion fails:
`(1,1,1,1,1)` satisfies `p₁ = p₂ = 0` and has all minors zero.

The proof: vanishing minors force at most two coordinate values `a, b`
(`two_values_of_minors`); `Σ (xᵢ − a)(xᵢ − b) = 0` gives `5ab = 0`, so one value is `0`;
then `p₁ = n·a` with `n ≤ 5` the number of coordinates equal to `a`, so `a = 0`.

Generic field, no `ℝ`.
-/

namespace QOU.BringsSurface.BringJacobianSmooth

open Finset

variable {K : Type*} [CommRing K] [IsDomain K]

/-- The `3 × 3` minor of the Jacobian of `(p₁, p₂, p₃)` on columns `i, j, k`. -/
def jacMinor (x : Fin 5 → K) (i j k : Fin 5) : K :=
  Matrix.det !![(1 : K), 1, 1; 2 * x i, 2 * x j, 2 * x k; 3 * x i ^ 2, 3 * x j ^ 2, 3 * x k ^ 2]

theorem jacMinor_eq (x : Fin 5 → K) (i j k : Fin 5) :
    jacMinor x i j k = 6 * ((x j - x i) * (x k - x i) * (x k - x j)) := by
  simp [jacMinor, Matrix.det_fin_three]
  ring

/-- Vanishing minors force at most two coordinate values. -/
theorem two_values_of_minors (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (x : Fin 5 → K)
    (hm : ∀ i j k, jacMinor x i j k = 0) : ∃ a b : K, ∀ i, x i = a ∨ x i = b := by
  have h6 : (6 : K) ≠ 0 := by
    have : (6 : K) = 2 * 3 := by norm_num
    rw [this]; exact mul_ne_zero h2 h3
  have hv : ∀ i j k, (x j - x i) * (x k - x i) * (x k - x j) = 0 := by
    intro i j k
    have := hm i j k
    rw [jacMinor_eq] at this
    exact (mul_eq_zero.1 this).resolve_left h6
  by_cases hall : ∀ i, x i = x 0
  · exact ⟨x 0, x 0, fun i => Or.inl (hall i)⟩
  · push_neg at hall
    obtain ⟨j, hj⟩ := hall
    refine ⟨x 0, x j, fun i => ?_⟩
    have := hv 0 j i
    rcases mul_eq_zero.1 this with h | h
    · rcases mul_eq_zero.1 h with h' | h'
      · exact absurd (sub_eq_zero.1 h') hj
      · exact Or.inl (sub_eq_zero.1 h')
    · exact Or.inr (sub_eq_zero.1 h)

/-- With values in `{a, 0}` and `Σ xᵢ = 0`, every coordinate is `0` when `2, 3, 5 ≠ 0`. -/
theorem eq_zero_of_two_values_zero [DecidableEq K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (h5 : (5 : K) ≠ 0)
    (x : Fin 5 → K) (a : K) (hx : ∀ i, x i = a ∨ x i = 0) (hs : ∑ i, x i = 0) : x = 0 := by
  have hsum : ∑ i, x i = ((univ.filter (fun i => x i = a)).card : K) * a := by
    have : ∀ i, x i = if x i = a then a else 0 := by
      intro i; rcases hx i with h | h
      · simp [h]
      · by_cases ha : x i = a
        · simp [ha]
        · simp [h]
    rw [Finset.sum_congr rfl (fun i _ => this i), Finset.sum_ite, Finset.sum_const_zero,
      add_zero, Finset.sum_const, nsmul_eq_mul]
  rw [hsum] at hs
  set n := (univ.filter (fun i => x i = a)).card with hn
  have hle : n ≤ 5 := by
    have := Finset.card_filter_le (univ : Finset (Fin 5)) (fun i => x i = a)
    simpa using this
  by_cases hn0 : n = 0
  · funext i
    rcases hx i with h | h
    · exfalso
      have hmem : i ∈ univ.filter (fun i => x i = a) := by simp [h]
      rw [hn] at hn0
      rw [Finset.card_eq_zero.1 hn0] at hmem
      simp at hmem
    · simpa using h
  · have hncast : (n : K) ≠ 0 := by
      interval_cases n
      · exact absurd rfl hn0
      · norm_num
      · exact_mod_cast h2
      · exact_mod_cast h3
      · have : ((4 : ℕ) : K) = 2 * 2 := by norm_num
        rw [this]; exact mul_ne_zero h2 h2
      · exact_mod_cast h5
    have ha : a = 0 := (mul_eq_zero.1 hs).resolve_left hncast
    funext i
    rcases hx i with h | h
    · simp [h, ha]
    · simpa using h

/-- **No singular point.** Over a field with `2, 3, 5 ≠ 0`, a vector with `p₁ = p₂ = 0` at which
every `3 × 3` Jacobian minor vanishes is zero. -/
theorem eq_zero_of_minors [DecidableEq K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0) (h5 : (5 : K) ≠ 0)
    (x : Fin 5 → K) (hp1 : ∑ i, x i = 0) (hp2 : ∑ i, x i ^ 2 = 0)
    (hm : ∀ i j k, jacMinor x i j k = 0) : x = 0 := by
  obtain ⟨a, b, hab⟩ := two_values_of_minors h2 h3 x hm
  -- `Σ (xᵢ − a)(xᵢ − b) = p₂ − (a + b) p₁ + 5ab = 0`
  have hq : ∀ i, (x i - a) * (x i - b) = 0 := by
    intro i; rcases hab i with h | h <;> simp [h]
  have hsum : ∑ i, (x i - a) * (x i - b) = ∑ i, x i ^ 2 - (a + b) * ∑ i, x i + 5 * (a * b) := by
    simp only [Fin.sum_univ_five]; ring
  have h5ab : 5 * (a * b) = 0 := by
    have h0 : ∑ i, (x i - a) * (x i - b) = 0 := Finset.sum_eq_zero (fun i _ => hq i)
    rw [hsum, hp1, hp2] at h0
    linear_combination h0
  rcases mul_eq_zero.1 ((mul_eq_zero.1 h5ab).resolve_left h5) with ha | hb
  · exact eq_zero_of_two_values_zero h2 h3 h5 x b
      (fun i => (hab i).elim (fun h => Or.inr (h.trans ha)) Or.inl) hp1
  · exact eq_zero_of_two_values_zero h2 h3 h5 x a
      (fun i => (hab i).elim Or.inl (fun h => Or.inr (h.trans hb))) hp1

/-- In characteristic 5 the hypothesis `5 ≠ 0` is needed: the all-ones vector satisfies
`p₁ = p₂ = 0` and has every minor zero. -/
theorem ones_counterexample (h5 : (5 : K) = 0) :
    (∑ _i : Fin 5, (1 : K)) = 0 ∧ (∑ _i : Fin 5, (1 : K) ^ 2) = 0 ∧
      ∀ i j k, jacMinor (fun _ => (1 : K)) i j k = 0 := by
  refine ⟨?_, ?_, fun i j k => by rw [jacMinor_eq]; ring⟩
  · simp only [Fin.sum_univ_five]; linear_combination h5
  · simp only [Fin.sum_univ_five]; linear_combination h5

end QOU.BringsSurface.BringJacobianSmooth
