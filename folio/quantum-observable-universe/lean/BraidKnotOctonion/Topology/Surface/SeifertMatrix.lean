/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.TrailingDegree

set_option autoImplicit false

/-!
# The Alexander polynomial of a Seifert matrix: degree span and end coefficients

Let `V` be an integer `n × n` matrix (in the application, `n = 2g` and `V` is the Seifert matrix
of a genus-`g` Seifert surface, with `V - Vᵀ` the intersection form of the surface). Put

    Δ_V(t) = det (t • V - Vᵀ) ∈ ℤ[t].

This file proves, by pure linear algebra:

* `seifertAlex_natDegree_le` : `natDegree Δ_V ≤ n`;
* `seifertAlex_coeff_card` : the coefficient of `tⁿ` is `det V`;
* `seifertAlex_coeff_zero` : the constant coefficient is `(-1)ⁿ det V`, so it is `det V` when
  `n` is even (`seifertAlex_coeff_zero_of_even`);
* `seifertAlex_eval_one` : `Δ_V(1) = det (V - Vᵀ)`, so `Δ_V ≠ 0` when `det (V - Vᵀ) = ±1`
  (`seifertAlex_ne_zero`);
* `seifertAlex_span_le` : `natDegree Δ_V - natTrailingDegree Δ_V ≤ n`;
* `seifertAlex_natDegree_eq`, `seifertAlex_leadingCoeff`, `seifertAlex_natTrailingDegree_eq`,
  `seifertAlex_trailingCoeff` : when `det V ≠ 0` the span is exactly `n` and both the leading and
  the trailing coefficient are `det V` (for `n` even).

Packaged for `n = 2g` with the unimodularity hypothesis `det (V - Vᵀ) = ±1` in
`seifert_genus_bound_algebraic`: `Δ_V` is nonzero, its span is at most `2g`, and its leading
coefficient is `det V` whenever `det V ≠ 0`.

This is the algebraic half of the genus lower bound `span Δ_K ≤ 2 g(K)`. The topological half —
that a Seifert surface of genus `g` yields a `2g × 2g` Seifert matrix with `det (V - Vᵀ) = ±1`
whose `Δ_V` is the Alexander polynomial of the knot up to units `± tᵏ` — is not here.
-/

namespace QOU.MathlibExt.Surface

open Polynomial Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- `Δ_V(t) = det (t • V - Vᵀ)`, written in the `X • A + C B` shape Mathlib's
`Polynomial.coeff_det_X_add_C_card` uses. -/
noncomputable def seifertAlex (V : Matrix n n ℤ) : ℤ[X] :=
  det ((X : ℤ[X]) • V.map C + (-Vᵀ).map C)

/-- Unfolded form: `Δ_V = det (X • V - Vᵀ)` with entries `X * C (V i j) - C (V j i)`. -/
theorem seifertAlex_apply (V : Matrix n n ℤ) :
    seifertAlex V = det (Matrix.of fun i j => (X : ℤ[X]) * C (V i j) - C (V j i)) := by
  unfold seifertAlex
  congr 1
  ext i j
  simp [sub_eq_add_neg]

theorem seifertAlex_natDegree_le (V : Matrix n n ℤ) :
    (seifertAlex V).natDegree ≤ Fintype.card n :=
  natDegree_det_X_add_C_le V (-Vᵀ)

theorem seifertAlex_coeff_card (V : Matrix n n ℤ) :
    (seifertAlex V).coeff (Fintype.card n) = det V :=
  coeff_det_X_add_C_card V (-Vᵀ)

theorem seifertAlex_coeff_zero (V : Matrix n n ℤ) :
    (seifertAlex V).coeff 0 = (-1) ^ Fintype.card n * det V := by
  rw [seifertAlex, coeff_det_X_add_C_zero, det_neg, det_transpose]

theorem seifertAlex_coeff_zero_of_even (V : Matrix n n ℤ) (hn : Even (Fintype.card n)) :
    (seifertAlex V).coeff 0 = det V := by
  rw [seifertAlex_coeff_zero, hn.neg_one_pow, one_mul]

/-- Evaluation at `t = 1` is the determinant of the intersection form `V - Vᵀ`. -/
theorem seifertAlex_eval_one (V : Matrix n n ℤ) :
    (seifertAlex V).eval 1 = det (V - Vᵀ) := by
  rw [seifertAlex, ← coe_evalRingHom, RingHom.map_det]
  congr 1
  ext i j
  simp [sub_eq_add_neg]

theorem seifertAlex_ne_zero (V : Matrix n n ℤ) (hV : det (V - Vᵀ) = 1 ∨ det (V - Vᵀ) = -1) :
    seifertAlex V ≠ 0 := by
  intro h
  have h1 := seifertAlex_eval_one V
  rw [h, eval_zero] at h1
  rcases hV with hV | hV <;> omega

/-- The degree span `natDegree - natTrailingDegree` is at most `n`. -/
theorem seifertAlex_span_le (V : Matrix n n ℤ) :
    (seifertAlex V).natDegree - (seifertAlex V).natTrailingDegree ≤ Fintype.card n :=
  (Nat.sub_le _ _).trans (seifertAlex_natDegree_le V)

theorem seifertAlex_natDegree_eq (V : Matrix n n ℤ) (h : det V ≠ 0) :
    (seifertAlex V).natDegree = Fintype.card n := by
  refine le_antisymm (seifertAlex_natDegree_le V) (le_natDegree_of_ne_zero ?_)
  rwa [seifertAlex_coeff_card]

theorem seifertAlex_leadingCoeff (V : Matrix n n ℤ) (h : det V ≠ 0) :
    (seifertAlex V).leadingCoeff = det V := by
  rw [leadingCoeff, seifertAlex_natDegree_eq V h, seifertAlex_coeff_card]

theorem seifertAlex_natTrailingDegree_eq (V : Matrix n n ℤ) (h : det V ≠ 0) :
    (seifertAlex V).natTrailingDegree = 0 := by
  apply Nat.eq_zero_of_le_zero
  apply natTrailingDegree_le_of_ne_zero
  rw [seifertAlex_coeff_zero]
  exact mul_ne_zero (pow_ne_zero _ (by norm_num)) h

theorem seifertAlex_trailingCoeff_of_even (V : Matrix n n ℤ) (h : det V ≠ 0)
    (hn : Even (Fintype.card n)) :
    (seifertAlex V).trailingCoeff = det V := by
  rw [trailingCoeff, seifertAlex_natTrailingDegree_eq V h, seifertAlex_coeff_zero_of_even V hn]

theorem seifertAlex_span_eq (V : Matrix n n ℤ) (h : det V ≠ 0) :
    (seifertAlex V).natDegree - (seifertAlex V).natTrailingDegree = Fintype.card n := by
  rw [seifertAlex_natDegree_eq V h, seifertAlex_natTrailingDegree_eq V h, Nat.sub_zero]

/-- **Algebraic half of the genus bound.** For a `2g × 2g` integer matrix `V` with
`det (V - Vᵀ) = ±1`, the polynomial `Δ_V(t) = det (t V - Vᵀ)` is nonzero, has degree span at
most `2g`, and when `det V ≠ 0` it has degree exactly `2g`, trailing degree `0`, and leading and
trailing coefficient `det V`. -/
theorem seifert_genus_bound_algebraic (g : ℕ) (V : Matrix (Fin (2 * g)) (Fin (2 * g)) ℤ)
    (hV : det (V - Vᵀ) = 1 ∨ det (V - Vᵀ) = -1) :
    seifertAlex V ≠ 0 ∧
    (seifertAlex V).natDegree - (seifertAlex V).natTrailingDegree ≤ 2 * g ∧
    (seifertAlex V).coeff (2 * g) = det V ∧
    (seifertAlex V).coeff 0 = det V ∧
    (det V ≠ 0 →
      (seifertAlex V).natDegree = 2 * g ∧ (seifertAlex V).natTrailingDegree = 0 ∧
      (seifertAlex V).leadingCoeff = det V ∧ (seifertAlex V).trailingCoeff = det V) := by
  have hc : Fintype.card (Fin (2 * g)) = 2 * g := Fintype.card_fin _
  have he : Even (Fintype.card (Fin (2 * g))) := by rw [hc]; exact even_two_mul g
  have hspan := seifertAlex_span_le V
  have hcard := seifertAlex_coeff_card V
  rw [hc] at hspan hcard
  refine ⟨seifertAlex_ne_zero V hV, hspan, hcard, seifertAlex_coeff_zero_of_even V he,
    fun h => ⟨?_, seifertAlex_natTrailingDegree_eq V h, seifertAlex_leadingCoeff V h,
    seifertAlex_trailingCoeff_of_even V h he⟩⟩
  have hdeg := seifertAlex_natDegree_eq V h
  rwa [hc] at hdeg

end QOU.MathlibExt.Surface
