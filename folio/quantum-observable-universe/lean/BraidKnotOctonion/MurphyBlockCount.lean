import BraidKnotOctonion.MurphyXSigmaEigen
import BraidKnotOctonion.MurphySpanning

/-!
# The seminormal module `S(μ)` kills the Murphy ideal above `λ` when `μ' ≤ₗ λ`

Brick 3 of the Hecke-core plan on issue #14857 (beans `qou-sfms`, `qou-img9`).

`MurphyXSigmaEigen.seminormalRepOf_xCompC_eq_zero` says that Murphy's symmetriser `x_c` acts by
zero on the seminormal module `S(μ)` as soon as, for one `j`, the first `j` blocks of `c` hold
more labels than the first `j` columns of `μ` hold cells. This file turns that count into the
order on partitions.

* `card_cells_col_lt`: the first `j` columns of `μ` hold `rowPrefix μ' j` cells, where `μ'` is
  the transpose, because column `k` of `μ` has `μ.colLen k = μ'.rowLen k` cells.
* `card_compBlk_lt`: the first `j` blocks of a composition `c` hold `c.sizeUpTo j` labels; for
  the row composition of `ν` that is `rowPrefix ν j`.
* `exists_rowPrefix_lt_of_lexGt`: if `ν >ₗ τ`, the partial sums of `ν` pass those of `τ` one
  row after the first row where the two differ.

Together: `x_ν` acts by zero on `S(μ)` whenever `ν >ₗ μ'`
(`seminormalRepOf_xRow_eq_zero_of_lexGt`). The two-sided ideal `H^{>λ}` spanned by
`X x_ν Y` with `ν >ₗ λ` therefore acts by zero on `S(μ)` whenever `μ' = λ` or `λ >ₗ μ'`
(`seminormalRepOf_eq_zero_of_mem_idealAbove`): every `ν` above `λ` is then above `μ'`.

All statements are over a commutative ring, with the cancellation hypothesis `hnzd` of
`MurphyXSigmaEigen` in place of a field.
-/

namespace QOU.BraidKnot.MurphyBlockCount

open Finset
open QOU.SchurWeyl
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp)
open QOU.BraidKnot.MurphyXSigmaEigen
open QOU.BraidKnot.HeckeCellularYoungBridge (rowComp sizeUpTo_rowComp)
open QOU.BraidKnot.PartitionLex (partitionLexGt)
open QOU.BraidKnot.PartitionLexWellFounded (PartOf lexGtOn)

/-! ### Counting cells by column -/

/-- **The first `j` columns of `μ` hold `rowPrefix μ' j` cells.** -/
theorem card_cells_col_lt (μ : YoungDiagram) (j : ℕ) :
    (μ.cells.filter fun x => x.2 < j).card = QOU.BraidKnot.rowPrefix μ.transpose j := by
  induction j with
  | zero => simp
  | succ j ih =>
      have hset : (μ.cells.filter fun x => x.2 < j + 1)
          = (μ.cells.filter fun x => x.2 < j) ∪ μ.col j := by
        ext x
        simp only [Finset.mem_filter, Finset.mem_union, YoungDiagram.mem_col_iff,
          YoungDiagram.mem_cells]
        by_cases hx : x ∈ μ
        · simp only [hx, true_and]
          omega
        · simp only [hx, false_and, or_self]
      have hdisj : Disjoint (μ.cells.filter fun x => x.2 < j) (μ.col j) := by
        rw [Finset.disjoint_left]
        intro x h1 h2
        simp only [Finset.mem_filter, YoungDiagram.mem_col_iff] at h1 h2
        obtain ⟨-, h1⟩ := h1
        obtain ⟨-, h2⟩ := h2
        omega
      rw [hset, Finset.card_union_of_disjoint hdisj, ih, QOU.BraidKnot.rowPrefix_succ,
        YoungDiagram.rowLen_transpose, YoungDiagram.colLen_eq_card]

/-! ### Counting labels by block -/

theorem index_lt_iff {n : ℕ} (c : Composition (n + 1)) (i : Fin (n + 1)) (j : ℕ) :
    (c.index i : ℕ) < j ↔ (i : ℕ) < c.sizeUpTo j := by
  constructor
  · intro h
    have h1 : (i : ℕ) < c.sizeUpTo ((c.index i : ℕ) + 1) := c.lt_sizeUpTo_index_succ i
    exact lt_of_lt_of_le h1 (c.monotone_sizeUpTo (Nat.succ_le_of_lt h))
  · intro h
    by_contra hcon
    push_neg at hcon
    have h1 : c.sizeUpTo (c.index i : ℕ) ≤ i := c.sizeUpTo_index_le i
    have h2 : c.sizeUpTo j ≤ c.sizeUpTo (c.index i : ℕ) := c.monotone_sizeUpTo hcon
    omega

/-- **The first `j` blocks of `c` hold `c.sizeUpTo j` labels.** -/
theorem card_compBlk_lt {n : ℕ} (c : Composition (n + 1)) (j : ℕ) :
    ((Finset.Icc 1 (n + 1)).filter fun e => compBlk c e < j).card = c.sizeUpTo j := by
  have hle := c.sizeUpTo_le j
  have hset : ((Finset.Icc 1 (n + 1)).filter fun e => compBlk c e < j)
      = Finset.Icc 1 (c.sizeUpTo j) := by
    ext e
    simp only [Finset.mem_filter, Finset.mem_Icc]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩
      unfold compBlk at h3
      rw [dif_pos (by omega)] at h3
      have h4 := (index_lt_iff c ⟨e - 1, by omega⟩ j).mp h3
      simp only at h4
      omega
    · rintro ⟨h1, h2⟩
      refine ⟨⟨h1, by omega⟩, ?_⟩
      unfold compBlk
      rw [dif_pos (by omega)]
      exact (index_lt_iff c ⟨e - 1, by omega⟩ j).mpr (by simp only; omega)
  rw [hset, Nat.card_Icc]
  omega

/-! ### Lex order and partial sums -/

/-- **Above in lex order, the partial sums pass:** if `ν >ₗ τ`, then one row after the first
row where they differ, the first rows of `ν` hold more cells than those of `τ`. -/
theorem exists_rowPrefix_lt_of_lexGt {ν τ : YoungDiagram} (h : partitionLexGt ν τ) :
    ∃ j, QOU.BraidKnot.rowPrefix τ j < QOU.BraidKnot.rowPrefix ν j := by
  obtain ⟨r, heq, hlt⟩ := h
  refine ⟨r + 1, ?_⟩
  have hr : QOU.BraidKnot.rowPrefix τ r = QOU.BraidKnot.rowPrefix ν r :=
    Finset.sum_congr rfl fun k hk => (heq k (Finset.mem_range.mp hk)).symm
  rw [QOU.BraidKnot.rowPrefix_succ, QOU.BraidKnot.rowPrefix_succ, hr]
  omega

/-! ### The vanishing on the seminormal module -/

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ}

/-- **`x_ν` acts by zero on `S(μ)` whenever `ν >ₗ μ'`.** -/
theorem seminormalRepOf_xRow_eq_zero_of_lexGt [DecidableEq R] {μ ν : YoungDiagram}
    (hqi : q * qi = 1) (hgu : GenericParameter.GenericUnits q) (hN : μ.cells.card = n + 1)
    (hν : Specht.nOf ν = n + 1) [DecidablePred (· ∈ youngOfComp (rowComp ν hν))]
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : R,
      (Seminormal.seminormalParam q d - (-qi)) * x = 0 → x = 0)
    (hlex : partitionLexGt ν μ.transpose) :
    SeminormalRep.seminormalRepOf q qi hqi hgu n hN (xCompC R hqi (rowComp ν hν)) = 0 := by
  obtain ⟨j, hj⟩ := exists_rowPrefix_lt_of_lexGt hlex
  refine seminormalRepOf_xCompC_eq_zero R hqi hgu hN (rowComp ν hν) hnzd (j := j) ?_
  rw [card_cells_col_lt, hN, card_compBlk_lt, sizeUpTo_rowComp]
  exact hj

/-- **`H^{>λ}` acts by zero on `S(μ)` when `μ' = λ` or `λ >ₗ μ'`.** The Murphy ideal above `λ`,
carried to the `σ`-presentation, lies in the kernel of the seminormal representation of every
shape whose transpose is at most `λ` in lex order. -/
theorem seminormalRepOf_eq_zero_of_mem_idealAbove [DecidableEq R] {μ : YoungDiagram}
    (hqi : q * qi = 1) (hgu : GenericParameter.GenericUnits q) (hN : μ.cells.card = n + 1)
    (hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : R,
      (Seminormal.seminormalParam q d - (-qi)) * x = 0 → x = 0)
    (lam : PartOf (n + 1)) (hμ : μ.transpose = lam.1 ∨ partitionLexGt lam.1 μ.transpose)
    {y : QOU.Hecke.IwahoriHecke R (qi ^ 2) n}
    (hy : y ∈ QOU.BraidKnot.MurphySpanning.idealAbove R (qi ^ 2) lam) :
    SeminormalRep.seminormalRepOf q qi hqi hgu n hN
      ((Sl3AltIwahori.toIwahoriSq R n hqi).symm y) = 0 := by
  induction hy using Submodule.span_induction with
  | mem y hy =>
      obtain ⟨ν, hν, X, Y, rfl⟩ := hy
      have hlex : partitionLexGt ν.1 μ.transpose := by
        rcases hμ with h | h
        · rw [h]; exact hν
        · exact QOU.BraidKnot.PartitionLex.partitionLexGt_trans hν h
      have hx := seminormalRepOf_xRow_eq_zero_of_lexGt hqi hgu hN ν.2 hnzd hlex
      rw [map_mul, map_mul, map_mul, map_mul]
      unfold xCompC at hx
      rw [hx, mul_zero, zero_mul]
  | zero => simp
  | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | smul r x _ hx => rw [map_smul, map_smul, hx, smul_zero]

end QOU.BraidKnot.MurphyBlockCount
