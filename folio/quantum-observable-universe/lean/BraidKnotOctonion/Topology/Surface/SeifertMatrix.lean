/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Matrix.Polynomial
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Degree.TrailingDegree
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The Alexander polynomial of a Seifert matrix: degree span, S-equivalence and skein relation

Let `R` be a commutative ring and `V` an `n × n` matrix over it (in the application `R = ℤ`,
`n = 2g`, and `V` is the Seifert matrix of a genus-`g` Seifert surface, with `V - Vᵀ` the
intersection form of the surface). Put

    Δ_V(t) = det (t • V - Vᵀ) ∈ R[t].

**One matrix.**

* `seifertAlex_natDegree_le`, `seifertAlex_span_le`: degree and degree span are at most `n`;
* `seifertAlex_coeff_card`, `seifertAlex_coeff_zero`: the end coefficients are `det V` and
  `(-1)ⁿ det V`;
* `seifertAlex_eval_one`: `Δ_V(1) = det (V - Vᵀ)`, so `Δ_V ≠ 0` when that is a unit;
* `seifertAlex_span_eq`: when `det V ≠ 0` the span is exactly `n`;
* `seifert_genus_bound_algebraic`: these facts for `n = 2g`.

**All matrices of one surface class.** Two Seifert matrices of the same link are related by
changes of basis and by the enlargements that come from adding a tube to the surface.
`SeifertStep` is that relation and `SEquiv` the equivalence it generates.

* `seifertAlex_congr`: a change of basis `V ↦ P V Pᵀ` multiplies `Δ` by `(det P)²`;
* `seifertAlex_enlarge`, `seifertAlex_enlarge'`: an enlargement multiplies `Δ` by `t`;
* `seifertAlex_sEquiv`: so `Δ` is an invariant of `SEquiv` up to units and powers of `t`;
* `span_le_of_sEquiv`: the span of `Δ_V` is at most the size of **every** matrix equivalent to `V`;
* `le_of_sEquiv`: a matrix with `det V ≠ 0` has the least size in its class.

**Skein relation.** `seifertAlex_skein`: if `V'` is `V` with `1` added to one diagonal entry and
`V₀` is `V` without that row and column, then `Δ_{V'} = Δ_V + (t - 1) Δ_{V₀}`.

That a link determines its Seifert matrices up to `SEquiv` is a theorem of topology and is not
proved here; with it, `span_le_of_sEquiv` reads `span Δ_K ≤ 2 g(K)`.

Ref: Seifert (1935); Lickorish, *An Introduction to Knot Theory*, chapters 6 and 8.
-/

namespace QOU.MathlibExt.Surface

open Polynomial Matrix

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

section One

variable (V : Matrix n n R)

/-- `Δ_V(t) = det (t • V - Vᵀ)`, written in the `X • A + C B` shape Mathlib's
`Polynomial.coeff_det_X_add_C_card` uses. -/
noncomputable def seifertAlex : R[X] :=
  det ((X : R[X]) • V.map C + (-Vᵀ).map C)

/-- Unfolded form: `Δ_V = det (X • V - Vᵀ)` with entries `X * C (V i j) - C (V j i)`. -/
theorem seifertAlex_apply :
    seifertAlex V = det (of fun i j => (X : R[X]) * C (V i j) - C (V j i)) := by
  unfold seifertAlex
  congr 1
  ext i j
  simp [sub_eq_add_neg]

theorem seifertAlex_natDegree_le : (seifertAlex V).natDegree ≤ Fintype.card n :=
  natDegree_det_X_add_C_le V (-Vᵀ)

theorem seifertAlex_coeff_card : (seifertAlex V).coeff (Fintype.card n) = det V :=
  coeff_det_X_add_C_card V (-Vᵀ)

theorem seifertAlex_coeff_zero :
    (seifertAlex V).coeff 0 = (-1) ^ Fintype.card n * det V := by
  rw [seifertAlex, coeff_det_X_add_C_zero, det_neg, det_transpose]

theorem seifertAlex_coeff_zero_of_even (hn : Even (Fintype.card n)) :
    (seifertAlex V).coeff 0 = det V := by
  rw [seifertAlex_coeff_zero, hn.neg_one_pow, one_mul]

/-- Evaluation at `t = 1` is the determinant of the intersection form `V - Vᵀ`. -/
theorem seifertAlex_eval_one : (seifertAlex V).eval 1 = det (V - Vᵀ) := by
  rw [seifertAlex, ← coe_evalRingHom, RingHom.map_det]
  congr 1
  ext i j
  simp [sub_eq_add_neg]

theorem seifertAlex_ne_zero (hV : det (V - Vᵀ) ≠ 0) : seifertAlex V ≠ 0 := by
  intro h
  rw [← seifertAlex_eval_one, h, eval_zero] at hV
  exact hV rfl

/-- The degree span `natDegree - natTrailingDegree` is at most `n`. -/
theorem seifertAlex_span_le :
    (seifertAlex V).natDegree - (seifertAlex V).natTrailingDegree ≤ Fintype.card n :=
  (Nat.sub_le _ _).trans (seifertAlex_natDegree_le V)

theorem seifertAlex_natDegree_eq (h : det V ≠ 0) :
    (seifertAlex V).natDegree = Fintype.card n := by
  refine le_antisymm (seifertAlex_natDegree_le V) (le_natDegree_of_ne_zero ?_)
  rwa [seifertAlex_coeff_card]

theorem seifertAlex_leadingCoeff (h : det V ≠ 0) : (seifertAlex V).leadingCoeff = det V := by
  rw [leadingCoeff, seifertAlex_natDegree_eq V h, seifertAlex_coeff_card]

theorem seifertAlex_natTrailingDegree_eq (h : det V ≠ 0) :
    (seifertAlex V).natTrailingDegree = 0 := by
  apply Nat.eq_zero_of_le_zero
  apply natTrailingDegree_le_of_ne_zero
  rw [seifertAlex_coeff_zero]
  exact fun e => h ((isUnit_one.neg.pow _).mul_right_eq_zero.1 e)

theorem seifertAlex_trailingCoeff_of_even (h : det V ≠ 0) (hn : Even (Fintype.card n)) :
    (seifertAlex V).trailingCoeff = det V := by
  rw [trailingCoeff, seifertAlex_natTrailingDegree_eq V h, seifertAlex_coeff_zero_of_even V hn]

theorem seifertAlex_span_eq (h : det V ≠ 0) :
    (seifertAlex V).natDegree - (seifertAlex V).natTrailingDegree = Fintype.card n := by
  rw [seifertAlex_natDegree_eq V h, seifertAlex_natTrailingDegree_eq V h, Nat.sub_zero]

/-- **A change of basis multiplies `Δ` by the square of its determinant.** -/
theorem seifertAlex_congr (P : Matrix n n R) :
    seifertAlex (P * V * Pᵀ) = C (det P) ^ 2 * seifertAlex V := by
  have e : (X : R[X]) • (P * V * Pᵀ).map C + (-(P * V * Pᵀ)ᵀ).map C
      = P.map C * ((X : R[X]) • V.map C + (-Vᵀ).map C) * (P.map C)ᵀ := by
    have h1 : (P * V * Pᵀ).map (C : R →+* R[X]) = P.map C * V.map C * (P.map C)ᵀ := by
      rw [Matrix.map_mul, Matrix.map_mul, transpose_map]
    have h2 : (-(P * V * Pᵀ)ᵀ).map (C : R →+* R[X])
        = P.map C * (-Vᵀ).map C * (P.map C)ᵀ := by
      rw [transpose_mul, transpose_mul, transpose_transpose, ← Matrix.mul_assoc,
        ← Matrix.neg_mul, ← Matrix.mul_neg, Matrix.map_mul, Matrix.map_mul, transpose_map]
    rw [h1, h2, Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul]
  have h3 : det (P.map (C : R →+* R[X])) = C (det P) := (RingHom.map_det C P).symm
  rw [seifertAlex, e, det_mul, det_mul, det_transpose, h3, seifertAlex]
  ring

end One

/-- **Algebraic half of the genus bound.** For a `2g × 2g` matrix `V` with `det (V - Vᵀ) ≠ 0`
(for a Seifert surface it is `1`), the polynomial `Δ_V(t) = det (t V - Vᵀ)` is nonzero, has degree
span at most `2g`, and when `det V ≠ 0` it has degree exactly `2g`, trailing degree `0`, and
leading and trailing coefficient `det V`. -/
theorem seifert_genus_bound_algebraic (g : ℕ) (V : Matrix (Fin (2 * g)) (Fin (2 * g)) R)
    (hV : det (V - Vᵀ) ≠ 0) :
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

/-! ## Bordered arrays -/

/-- A square array of size `k`. -/
abbrev Sq (R : Type*) (k : ℕ) := Matrix (Fin k) (Fin k) R

/-- The bordered array with corner `c`, first row `a` and first column `b`. -/
def border {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) : Sq R (k + 1) :=
  of (Fin.cons (Fin.cons c a) fun i => Fin.cons (b i) (V i))

/-- The array `t V - Vᵀ`. -/
noncomputable def pencil {k : ℕ} (V : Sq R k) : Sq R[X] k :=
  of fun i j => (X : R[X]) * C (V i j) - C (V j i)

theorem seifertAlex_eq_pencil {k : ℕ} (V : Sq R k) : seifertAlex V = det (pencil V) :=
  seifertAlex_apply V

theorem pencil_border {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) :
    pencil (border c a b V)
      = border (X * C c - C c) (fun j => X * C (a j) - C (b j))
          (fun j => X * C (b j) - C (a j)) (pencil V) := by
  ext1 i j
  refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j <;>
    simp [border, pencil]

/-- The determinant of a bordered array whose first row is zero after the corner. -/
theorem det_border_row_zero {k : ℕ} (c : R) (b : Fin k → R) (V : Sq R k) :
    det (border c 0 b V) = c * det V := by
  have e : (border c 0 b V).submatrix Fin.succ (Fin.succAbove 0) = V := by
    ext i j; simp [border]
  rw [det_succ_row_zero, Fin.sum_univ_succ, e]
  simp [border]

/-- The corner enters the determinant of a bordered array linearly. -/
theorem det_border_add {k : ℕ} (c e : R) (a b : Fin k → R) (V : Sq R k) :
    det (border (c + e) a b V) = det (border c a b V) + e * det V := by
  have h : ∀ d : R, ∀ j, (border d a b V).submatrix Fin.succ (Fin.succAbove j)
      = (border c a b V).submatrix Fin.succ (Fin.succAbove j) := fun d j => by
    ext i l; simp [border]
  have h0 : ∀ d : R, (border d a b V).submatrix Fin.succ (Fin.succAbove 0) = V := fun d => by
    ext i j; simp [border]
  rw [det_succ_row_zero, det_succ_row_zero, Fin.sum_univ_succ, Fin.sum_univ_succ, h0, h0]
  simp only [h (c + e)]
  simp [border]
  ring

/-- The determinant of the array of a tube: first row `(0, p, 0)`, first column `(0, r, 0)`. -/
theorem det_tube {k : ℕ} (p r c : R) (a b : Fin k → R) (V : Sq R k) :
    det (border 0 (Fin.cons p 0) (Fin.cons r 0) (border c a b V)) = -(p * r) * det V := by
  set M := border 0 (Fin.cons p 0) (Fin.cons r 0) (border c a b V) with hM
  have h0 : M 0 0 = 0 := by simp [hM, border]
  have h1 : M 0 (Fin.succ 0) = p := by simp [hM, border]
  have h2 : ∀ j : Fin k, M 0 j.succ.succ = 0 := fun j => by simp [hM, border]
  have e : (M.submatrix Fin.succ (Fin.succAbove (Fin.succ 0)))ᵀ = border r 0 a Vᵀ := by
    ext1 i j
    refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j <;>
      simp [hM, border, Fin.succAbove, Fin.lt_def]
  have d : det (M.submatrix Fin.succ (Fin.succAbove (Fin.succ 0))) = r * det V := by
    rw [← det_transpose, e, det_border_row_zero, det_transpose]
  rw [det_succ_row_zero, Fin.sum_univ_succ, Fin.sum_univ_succ, h0, h1, d]
  simp [h2]
  ring

/-! ## The skein relation -/

/-- **The skein relation of Seifert matrices.** Adding `1` to the self-linking of one curve changes
`Δ` by `t - 1` times the `Δ` of the array without that curve. -/
theorem seifertAlex_skein {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) :
    seifertAlex (border (c + 1) a b V)
      = seifertAlex (border c a b V) + (X - 1) * seifertAlex V := by
  have e : (X * C (c + 1) - C (c + 1) : R[X]) = (X * C c - C c) + (X - 1) := by
    rw [C_add, C_1]; ring
  rw [seifertAlex_eq_pencil, seifertAlex_eq_pencil, seifertAlex_eq_pencil, pencil_border,
    pencil_border, e, det_border_add]

/-! ## Enlargements and S-equivalence -/

/-- **Enlargement** by a tube: two new basis curves, the meridian `y` of the tube (index `0`) and a
curve `x` through it (index `1`), with `lk(x, y⁺) = 1`, `lk(y, x⁺) = 0`, and `y` unlinked from the
old curves. The numbers `c, a, b` say how `x` links itself and the old curves. -/
def enlarge {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) : Sq R (k + 2) :=
  border 0 (Fin.cons 0 0) (Fin.cons 1 0) (border c a b V)

/-- The enlargement by a tube on the other side: `lk(x, y⁺) = 0`, `lk(y, x⁺) = 1`. -/
def enlarge' {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) : Sq R (k + 2) :=
  border 0 (Fin.cons 1 0) (Fin.cons 0 0) (border c a b V)

private theorem cons_pencil {k : ℕ} (p r : R) :
    (fun j => X * C ((Fin.cons p 0 : Fin (k + 1) → R) j) - C ((Fin.cons r 0 : Fin (k + 1) → R) j))
      = (Fin.cons (X * C p - C r) 0 : Fin (k + 1) → R[X]) := by
  funext j
  refine Fin.cases ?_ (fun j => ?_) j <;> simp

/-- **An enlargement multiplies `Δ` by `t`.** -/
theorem seifertAlex_enlarge {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) :
    seifertAlex (enlarge c a b V) = X * seifertAlex V := by
  rw [seifertAlex_eq_pencil, seifertAlex_eq_pencil, enlarge, pencil_border, pencil_border,
    cons_pencil, cons_pencil, C_0, mul_zero, sub_zero, det_tube]
  simp

/-- The enlargement on the other side does the same. -/
theorem seifertAlex_enlarge' {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) :
    seifertAlex (enlarge' c a b V) = X * seifertAlex V := by
  rw [seifertAlex_eq_pencil, seifertAlex_eq_pencil, enlarge', pencil_border, pencil_border,
    cons_pencil, cons_pencil, C_0, mul_zero, sub_zero, det_tube]
  simp

/-- One step between Seifert matrices of the same link: a change of basis or an enlargement. -/
inductive SeifertStep : (Σ k, Sq R k) → (Σ k, Sq R k) → Prop
  | congr {k : ℕ} (V P : Sq R k) (h : IsUnit (det P)) : SeifertStep ⟨k, V⟩ ⟨k, P * V * Pᵀ⟩
  | enlarge {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) :
      SeifertStep ⟨k, V⟩ ⟨k + 2, enlarge c a b V⟩
  | enlarge' {k : ℕ} (c : R) (a b : Fin k → R) (V : Sq R k) :
      SeifertStep ⟨k, V⟩ ⟨k + 2, enlarge' c a b V⟩

/-- **S-equivalence**: the equivalence relation generated by changes of basis and enlargements. -/
def SEquiv : (Σ k, Sq R k) → (Σ k, Sq R k) → Prop := Relation.EqvGen SeifertStep

/-- **`Δ` is an invariant of S-equivalence up to units and powers of `t`.** -/
theorem seifertAlex_sEquiv {V W : Σ k, Sq R k} (h : SEquiv V W) :
    ∃ (u : Rˣ) (i j : ℕ), C (u : R) * X ^ i * seifertAlex V.2 = X ^ j * seifertAlex W.2 := by
  induction h with
  | rel V W h =>
    cases h with
    | congr V P h =>
      obtain ⟨u, hu⟩ := h
      refine ⟨u ^ 2, 0, 0, ?_⟩
      simp only [seifertAlex_congr, ← hu, Units.val_pow_eq_pow_val, C_pow]
      ring
    | enlarge c a b V => exact ⟨1, 1, 0, by simp [seifertAlex_enlarge]⟩
    | enlarge' c a b V => exact ⟨1, 1, 0, by simp [seifertAlex_enlarge']⟩
  | refl V => exact ⟨1, 0, 0, by simp⟩
  | symm V W _ ih =>
    obtain ⟨u, i, j, e⟩ := ih
    refine ⟨u⁻¹, j, i, ?_⟩
    have hu : C ((u⁻¹ : Rˣ) : R) * C (u : R) = 1 := by rw [← C_mul, Units.inv_mul, C_1]
    calc C ((u⁻¹ : Rˣ) : R) * X ^ j * seifertAlex W.2
        = C ((u⁻¹ : Rˣ) : R) * (X ^ j * seifertAlex W.2) := by ring
      _ = (C ((u⁻¹ : Rˣ) : R) * C (u : R)) * (X ^ i * seifertAlex V.2) := by rw [← e]; ring
      _ = X ^ i * seifertAlex V.2 := by rw [hu, one_mul]
  | trans V W Z _ _ ih1 ih2 =>
    obtain ⟨u, i, j, e⟩ := ih1
    obtain ⟨v, k, l, f⟩ := ih2
    refine ⟨v * u, i + k, j + l, ?_⟩
    calc C ((v * u : Rˣ) : R) * X ^ (i + k) * seifertAlex V.2
        = C (v : R) * X ^ k * (C (u : R) * X ^ i * seifertAlex V.2) := by
          rw [Units.val_mul, C_mul]; ring
      _ = X ^ j * (C (v : R) * X ^ k * seifertAlex W.2) := by rw [e]; ring
      _ = X ^ (j + l) * seifertAlex Z.2 := by rw [f]; ring

/-- The degree span of a polynomial. -/
noncomputable def span (p : R[X]) : ℕ := p.natDegree - p.natTrailingDegree

theorem span_unit_mul (u : Rˣ) (p : R[X]) : span (C (u : R) * p) = span p := by
  have hs : (C (u : R) * p).support = p.support := by
    ext n; simp [mem_support_iff, coeff_C_mul, u.isUnit.mul_right_eq_zero]
  have h1 : (C (u : R) * p).natDegree = p.natDegree := by
    rw [natDegree, natDegree, degree, degree, hs]
  have h2 : (C (u : R) * p).natTrailingDegree = p.natTrailingDegree := by
    rw [natTrailingDegree, natTrailingDegree, trailingDegree, trailingDegree, hs]
  rw [span, span, h1, h2]

theorem span_X_pow_mul (i : ℕ) (p : R[X]) : span (X ^ i * p) = span p := by
  by_cases hp : p = 0
  · simp [hp]
  · have : Nontrivial R := nontrivial_of_ne p.leadingCoeff 0 (leadingCoeff_ne_zero.2 hp)
    rw [mul_comm, span, span, natDegree_mul_X_pow i hp, natTrailingDegree_mul_X_pow hp]
    omega

/-- **The genus bound over a whole S-equivalence class.** The degree span of `Δ_V` is at most the
size of every matrix S-equivalent to `V`. -/
theorem span_le_of_sEquiv {V W : Σ k, Sq R k} (h : SEquiv V W) :
    span (seifertAlex V.2) ≤ W.1 := by
  obtain ⟨u, i, j, e⟩ := seifertAlex_sEquiv h
  have hs : span (seifertAlex V.2) = span (seifertAlex W.2) := by
    rw [← span_X_pow_mul i, ← span_unit_mul u, ← mul_assoc, e, span_X_pow_mul]
  rw [hs]
  simpa [span] using seifertAlex_span_le W.2

/-- **A Seifert matrix with nonzero determinant has the least size in its class.** -/
theorem le_of_sEquiv {V W : Σ k, Sq R k} (hV : det V.2 ≠ 0) (h : SEquiv V W) : V.1 ≤ W.1 := by
  have e : span (seifertAlex V.2) = V.1 := by simpa [span] using seifertAlex_span_eq V.2 hV
  exact e ▸ span_le_of_sEquiv h

end QOU.MathlibExt.Surface
