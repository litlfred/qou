/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.TwoRowSpinDuality
import HeckeTemperleyLieb.HoefsmitRep

/-!
# The two-row content sum over Young-diagram cells

Bookkeeping that ties `QOU.Nuclear.TwoRowSpinDuality.jm` (the explicit two-row Jucys–Murphy
content sum, first row contents `0..a−1`, second row `−1..b−2`) to the repo's content sum over the
cells of a Young diagram, `cellContent (i, j) = j − i`.

* `cells_eq_twoRow`: a Young diagram with row lengths `a, b, 0` has cells
  `{(0, j) | j < a} ∪ {(1, j) | j < b}`.
* `sum_cells_qp_eq_jm`, `sum_cells_qp_neg_eq_jmBar`: `Σ_{c ∈ μ} q^{2·content c} = JM(a, b)` and
  `Σ_{c ∈ μ} q^{−2·content c} = JM̄(a, b)` (any commutative ring, `q` a unit).

Applied to `shape lam` this rewrites Ram's block eigenvalue `cellContentCoshSum lam q`
(`QJucysMurphy`, summand `q^{2c} + q^{−2c}`) of a two-row partition as `JM(a,b) + JM̄(a,b)`, so
the spectral relations `jm_spectral`, `jmBar_spectral` apply to it. That last step is stated in
the audit, not here: `cellContentCoshSum` is defined over a field, and this file stays over a
commutative ring.

Bean `qou-brng`. Audit: `docs/audits/2026-12-04-block-invariants-and-spin-duality.md` §6.
-/

set_option autoImplicit false

namespace QOU.Nuclear.TwoRowContentSum

open Finset QOU.Nuclear.TwoRowSpinDuality QOU.SchurWeyl

set_option backward.isDefEq.respectTransparency false in
/-- **Cells of a two-row diagram.** If `μ` has row lengths `a`, `b` and an empty third row, its
cells are the first row `{(0, j) | j < a}` and the second row `{(1, j) | j < b}`. -/
theorem cells_eq_twoRow (μ : YoungDiagram) {a b : ℕ} (ha : μ.rowLen 0 = a) (hb : μ.rowLen 1 = b)
    (h2 : μ.rowLen 2 = 0) :
    μ.cells = (range a).map ⟨fun j => (0, j), fun _ _ h => (Prod.mk.inj h).2⟩
      ∪ (range b).map ⟨fun j => (1, j), fun _ _ h => (Prod.mk.inj h).2⟩ := by
  ext ⟨i, j⟩
  simp only [YoungDiagram.mem_cells, mem_union, mem_map, mem_range, Function.Embedding.coeFn_mk,
    Prod.mk.injEq]
  rw [YoungDiagram.mem_iff_lt_rowLen]
  constructor
  · intro h
    rcases i with _ | _ | i
    · exact Or.inl ⟨j, by omega, rfl, rfl⟩
    · exact Or.inr ⟨j, by rw [← hb]; exact h, rfl, rfl⟩
    · have := μ.rowLen_anti 2 (i + 1 + 1) (by omega)
      omega
  · rintro (⟨k, hk, rfl, rfl⟩ | ⟨k, hk, rfl, rfl⟩) <;> omega

theorem disjoint_rows (a b : ℕ) :
    Disjoint ((range a).map (⟨fun j => (0, j), fun _ _ h => (Prod.mk.inj h).2⟩ : ℕ ↪ ℕ × ℕ))
      ((range b).map (⟨fun j => (1, j), fun _ _ h => (Prod.mk.inj h).2⟩ : ℕ ↪ ℕ × ℕ)) := by
  rw [disjoint_left]
  simp only [mem_map, mem_range, Function.Embedding.coeFn_mk, not_exists, not_and]
  rintro _ ⟨k, _, rfl⟩ l _ h
  exact absurd (Prod.mk.inj h).1 (by decide)

variable {R : Type*} [CommRing R] (q : Rˣ)

set_option backward.isDefEq.respectTransparency false in
/-- **Content sum over cells = `JM(a, b)`.** -/
theorem sum_cells_qp_eq_jm (μ : YoungDiagram) {a b : ℕ} (ha : μ.rowLen 0 = a)
    (hb : μ.rowLen 1 = b) (h2 : μ.rowLen 2 = 0) :
    ∑ c ∈ μ.cells, qp q (2 * cellContent c) = (jm q a b : R) := by
  rw [cells_eq_twoRow μ ha hb h2, sum_union (disjoint_rows a b), sum_map, sum_map, jm]
  congr 1
  all_goals
    refine sum_congr rfl (fun t _ => ?_)
    simp only [Function.Embedding.coeFn_mk, cellContent]
    congr 1
    push_cast
    ring

set_option backward.isDefEq.respectTransparency false in
/-- **Bar content sum over cells = `JM̄(a, b)`.** -/
theorem sum_cells_qp_neg_eq_jmBar (μ : YoungDiagram) {a b : ℕ} (ha : μ.rowLen 0 = a)
    (hb : μ.rowLen 1 = b) (h2 : μ.rowLen 2 = 0) :
    ∑ c ∈ μ.cells, qp q (-(2 * cellContent c)) = (jmBar q a b : R) := by
  rw [cells_eq_twoRow μ ha hb h2, sum_union (disjoint_rows a b), sum_map, sum_map, jmBar]
  congr 1
  all_goals
    refine sum_congr rfl (fun t _ => ?_)
    simp only [Function.Embedding.coeFn_mk, cellContent]
    congr 1
    push_cast
    ring

end QOU.Nuclear.TwoRowContentSum
