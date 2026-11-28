/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Core.YoungDiagramCellsBridges
import BraidKnotOctonion.BoxContent
import BraidKnotOctonion.HookLengthFormula
import HeckeTemperleyLieb.BraidKnot.StandardYoungTableau
import HeckeTemperleyLieb.OcneanuWeight
import HeckeTemperleyLieb.OcneanuRankFamily
import ToricConicOpt.TypeBFoldedCrystalCombinatorics

/-!
# Complete Young-Diagram Cell-Content, Axial-Distance, Hook-Length, & `gbDepth` Bridges (`0bt9`, `cdup`)

Completes the unification and cross-module bridging of Young-diagram cell statistics (`content`,
`axialDistance`, `hookLength`, `hookProduct`, and `gbDepth`) across the Lean library tree
(`0 sorry`, `0` custom axioms, `0` `[Field]` binders):

1. **§1 — Remaining Library `content` & `axialDistance` Bridges (`cdup` completion):**
   `QOU.Core.YoungDiagramCellsBridges` bridged 10 library copies of `content` and 3 of `axialDistance`.
   Fresh whole-tree measurement (`2026-11-28`) identified **three additional library `content` copies**
   and **one additional library `axialDistance` copy**, all bridged here by `rfl` (and co-imported
   simultaneously to certify zero fully-qualified name collisions across all 13 host modules):
   - `QOU.Eightfold.OcneanuRankFamily.content` (`HeckeTemperleyLieb/OcneanuRankFamily.lean:255`);
   - `QOU.BraidKnot.boxContent` & `QOU.BraidKnot.axialDistance` (`BraidKnotOctonion/BoxContent.lean:68,161`);
   - `QOU.Archimedean.TypeBCrystal.Cell.content` (`ToricConicOpt/TypeBFoldedCrystalCombinatorics.lean:46`).
   (In parallel, the two standalone content-block sibling copies in `y-lambda-recipe-from-partition.lean`
   and `jucys-murphy-central-elements-qou.lean` import `HeckeTemperleyLieb.YoungDiagramCells` directly
   and record their own `rfl` bridges.)

2. **§2 — Five-Way `YoungDiagram` Hook-Length & Hook-Product Unification + `gbDepth` Transpose Symmetry (`0bt9`):**
   Unifies all five `YoungDiagram` hook-length definitions in the library:
   - `QOU.MathlibExt.YoungDiagramCells.hook` (`ℤ`-valued);
   - `QOU.BraidKnot.TwoFiltrationBridge.hookLength` (`ℕ`-valued);
   - `YoungDiagram.hookLength` (`BraidKnotOctonion/HookLengthFormula.lean`);
   - `QOU.BraidKnot.StandardYoungTableau.hookLength` (`HeckeTemperleyLieb/BraidKnot/StandardYoungTableau.lean`);
   - `QOU.SchurWeyl.hookLength` (`HeckeTemperleyLieb/OcneanuWeight.lean`);
   proves unconditional equality `StandardYoungTableau.hookLength μ i j = μ.hookLength i j` and
   `QOU.BraidKnot.hookProduct μ = μ.hookLengthProduct`, and proves unconditional conjugate-partition
   symmetry `TwoFiltrationBridge.hookLength μ.transpose c.swap = TwoFiltrationBridge.hookLength μ c`
   and `QOU.BraidKnot.gbDepth μ.transpose = QOU.BraidKnot.gbDepth μ`.

3. **§3 — Division-Free `[CommRing R]` Realizations of `TwoFiltrationBridge.SeminormalEigenvalue`:**
   Constructs explicit, unconditional `SeminormalEigenvalue R` structures for both:
   - additive `S_n` Jucys–Murphy content eigenvalues `c ↦ (c : R)` over `[Ring R] [CharZero R]`;
   - multiplicative `H_n(q)` Jucys–Murphy content eigenvalues `c ↦ ((q ^ (2 * c) : Rˣ) : R)` over any
     strict ordered commutative ring `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with
     `1 < (q : R)` (`0` `[Field]` binders), proving `#{q^{2 c(□)} : □ ∈ μ} = gbDepth μ`.

-- Ref: [macdonald1995] I. G. Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed., Oxford (1995), §I.1.
-- Ref: [murphy1995] G. E. Murphy, J. Algebra 173 (1995), 97–121.
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988), 349–383.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.MathlibExt.YoungDiagramCells

/-! ## §1. Remaining Library `content` & `axialDistance` Bridges (`cdup`) -/

/-- Bridge 11: `QOU.Eightfold.OcneanuRankFamily.content` (`OcneanuRankFamily.lean:255`). -/
theorem content_eq_ocneanuRankFamily (i j : ℕ) :
    content (i, j) = QOU.Eightfold.OcneanuRankFamily.content i j := rfl

/-- Bridge 12: `QOU.BraidKnot.boxContent` (`BoxContent.lean:68`). -/
theorem content_eq_boxContent (x : QOU.BraidKnot.Cell) :
    content (x.row, x.col) = QOU.BraidKnot.boxContent x := rfl

/-- Bridge 13: `QOU.Archimedean.TypeBCrystal.Cell.content`
(`TypeBFoldedCrystalCombinatorics.lean:46`). -/
theorem content_eq_typeBCrystal (x : QOU.Archimedean.TypeBCrystal.Cell) :
    content (x.row, x.col) = x.content := rfl

/-- Fourth `axialDistance` copy: `QOU.BraidKnot.axialDistance` (`BoxContent.lean:161`). -/
theorem axialDistance_eq_boxContent (x y : QOU.BraidKnot.Cell) :
    axialDistance (x.row, x.col) (y.row, y.col) = QOU.BraidKnot.axialDistance x y := rfl

/-! ## §2. Five-Way `YoungDiagram` Hook-Length Unification & `gbDepth` Transpose Symmetry (`0bt9`) -/

/-- Cardinality of cells strictly right of `(i, j)` in row `i` equals `μ.rowLen i - j - 1`
unconditionally for all `i, j : ℕ`. -/
theorem card_cells_row_gt (μ : YoungDiagram) (i j : ℕ) :
    (μ.cells.filter (fun c => c.1 = i ∧ j < c.2)).card = μ.rowLen i - j - 1 := by
  rw [← Finset.card_range (μ.rowLen i - j - 1)]
  refine Finset.card_nbij' (fun c => c.2 - (j + 1)) (fun k => (i, j + 1 + k)) ?_ ?_ ?_ ?_
  · rintro ⟨ci, cj⟩ hc
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range,
      YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen] at hc ⊢
    rcases hc with ⟨hmem, rfl, hjlt⟩
    omega
  · intro k hk
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range,
      YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen] at hk ⊢
    exact ⟨by omega, trivial, by omega⟩
  · rintro ⟨ci, cj⟩ hc
    simp only [Finset.mem_coe, Finset.mem_filter, YoungDiagram.mem_cells,
      YoungDiagram.mem_iff_lt_rowLen] at hc
    ext <;> dsimp only <;> omega
  · intro k _
    dsimp only; omega

/-- Cardinality of cells weakly right of `(i, j)` in row `i` equals `μ.rowLen i - j`
unconditionally for all `i, j : ℕ`. -/
theorem card_cells_row_ge (μ : YoungDiagram) (i j : ℕ) :
    (μ.cells.filter (fun c => c.1 = i ∧ j ≤ c.2)).card = μ.rowLen i - j := by
  rw [← Finset.card_range (μ.rowLen i - j)]
  refine Finset.card_nbij' (fun c => c.2 - j) (fun k => (i, j + k)) ?_ ?_ ?_ ?_
  · rintro ⟨ci, cj⟩ hc
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range,
      YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen] at hc ⊢
    rcases hc with ⟨hmem, rfl, hjle⟩
    omega
  · intro k hk
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range,
      YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen] at hk ⊢
    exact ⟨by omega, trivial, by omega⟩
  · rintro ⟨ci, cj⟩ hc
    simp only [Finset.mem_coe, Finset.mem_filter, YoungDiagram.mem_cells,
      YoungDiagram.mem_iff_lt_rowLen] at hc
    ext <;> dsimp only <;> omega
  · intro k _
    dsimp only; omega

/-- Cardinality of cells strictly below `(i, j)` in column `j` equals `μ.colLen j - i - 1`
unconditionally for all `i, j : ℕ`. -/
theorem card_cells_col_gt (μ : YoungDiagram) (i j : ℕ) :
    (μ.cells.filter (fun c => c.2 = j ∧ i < c.1)).card = μ.colLen j - i - 1 := by
  rw [← Finset.card_range (μ.colLen j - i - 1)]
  refine Finset.card_nbij' (fun c => c.1 - (i + 1)) (fun k => (i + 1 + k, j)) ?_ ?_ ?_ ?_
  · rintro ⟨ci, cj⟩ hc
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range,
      YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen] at hc ⊢
    rcases hc with ⟨hmem, rfl, hilt⟩
    omega
  · intro k hk
    simp only [Finset.mem_coe, Finset.mem_filter, Finset.mem_range,
      YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen] at hk ⊢
    exact ⟨by omega, trivial, by omega⟩
  · rintro ⟨ci, cj⟩ hc
    simp only [Finset.mem_coe, Finset.mem_filter, YoungDiagram.mem_cells,
      YoungDiagram.mem_iff_lt_colLen] at hc
    ext <;> dsimp only <;> omega
  · intro k _
    dsimp only; omega

/-- **Unconditional equality of `StandardYoungTableau.hookLength` and `YoungDiagram.hookLength`**
at every `(i, j : ℕ)`. -/
theorem syt_hookLength_eq_youngDiagram_hookLength (μ : YoungDiagram) (i j : ℕ) :
    QOU.BraidKnot.StandardYoungTableau.hookLength μ i j = μ.hookLength i j := by
  simp only [QOU.BraidKnot.StandardYoungTableau.hookLength, YoungDiagram.hookLength,
    YoungDiagram.armLength, YoungDiagram.legLength, card_cells_row_gt, card_cells_col_gt]

/-- **Unconditional equality of the two Frame–Robinson–Thrall hook-length products:**
`QOU.BraidKnot.hookProduct μ = μ.hookLengthProduct`. -/
theorem hookProduct_eq_hookLengthProduct (μ : YoungDiagram) :
    QOU.BraidKnot.hookProduct μ = μ.hookLengthProduct := by
  simp only [QOU.BraidKnot.hookProduct, YoungDiagram.hookLengthProduct,
    syt_hookLength_eq_youngDiagram_hookLength]

/-- **Five-way `YoungDiagram` hook-length agreement on diagram cells `c ∈ μ`:**
`YoungDiagram.hookLength`, `StandardYoungTableau.hookLength`, `QOU.SchurWeyl.hookLength`,
`TwoFiltrationBridge.hookLength`, and `YoungDiagramCells.hook` (cast from `ℕ` to `ℤ`) all coincide. -/
theorem all_five_hookLengths_agree {μ : YoungDiagram} {c : ℕ × ℕ} (hc : c ∈ μ) :
    μ.hookLength c.1 c.2 = QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c ∧
      QOU.BraidKnot.StandardYoungTableau.hookLength μ c.1 c.2 =
        QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c ∧
      QOU.SchurWeyl.hookLength μ c = QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c ∧
      hook μ c = (QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c : ℤ) := by
  have hj : c.2 < μ.rowLen c.1 := YoungDiagram.mem_iff_lt_rowLen.mp hc
  have hi : c.1 < μ.colLen c.2 := YoungDiagram.mem_iff_lt_colLen.mp hc
  have h1 : μ.hookLength c.1 c.2 = QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c := by
    rw [μ.hookLength_eq_of_mem hc]; rfl
  refine ⟨h1, ?_, ?_, hook_eq_hookLength hc⟩
  · rw [syt_hookLength_eq_youngDiagram_hookLength, h1]
  · simp only [QOU.SchurWeyl.hookLength, QOU.BraidKnot.TwoFiltrationBridge.hookLength,
      card_cells_row_ge, card_cells_col_gt]
    omega

/-- Conjugate-diagram symmetry of `TwoFiltrationBridge.hookLength`. -/
theorem twoFiltration_hookLength_transpose (μ : YoungDiagram) (c : ℕ × ℕ) :
    QOU.BraidKnot.TwoFiltrationBridge.hookLength μ.transpose c.swap =
      QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c := by
  simp only [QOU.BraidKnot.TwoFiltrationBridge.hookLength, Prod.fst_swap, Prod.snd_swap,
    YoungDiagram.rowLen_transpose, YoungDiagram.colLen_transpose]
  omega

/-- **Unconditional conjugate-partition invariance of `gbDepth` (`0bt9`):**
`gbDepth μ.transpose = gbDepth μ` for every `μ : YoungDiagram` (empty or nonempty). -/
theorem gbDepth_transpose (μ : YoungDiagram) :
    QOU.BraidKnot.gbDepth μ.transpose = QOU.BraidKnot.gbDepth μ := by
  apply le_antisymm
  · refine Finset.sup_le fun c hc => ?_
    have hswap : c.swap ∈ μ.cells := by
      rw [YoungDiagram.mem_cells] at hc ⊢
      exact YoungDiagram.mem_transpose.mp hc
    have hEq : QOU.BraidKnot.TwoFiltrationBridge.hookLength μ.transpose c =
        QOU.BraidKnot.TwoFiltrationBridge.hookLength μ c.swap := by
      have h := twoFiltration_hookLength_transpose μ c.swap
      rwa [Prod.swap_swap] at h
    rw [hEq]
    exact Finset.le_sup (f := fun d => QOU.BraidKnot.TwoFiltrationBridge.hookLength μ d) hswap
  · refine Finset.sup_le fun c hc => ?_
    have hswap : c.swap ∈ μ.transpose.cells := by
      rw [YoungDiagram.mem_cells] at hc ⊢
      exact YoungDiagram.mem_transpose.mpr hc
    rw [← twoFiltration_hookLength_transpose μ c]
    exact Finset.le_sup
      (f := fun d => QOU.BraidKnot.TwoFiltrationBridge.hookLength μ.transpose d) hswap

/-! ## §3. Division-Free `[CommRing R]` Realizations of `TwoFiltrationBridge.SeminormalEigenvalue` -/

/-- Additive `S_n` Jucys–Murphy content-eigenvalue realization `c ↦ (c : R)` of
`QOU.BraidKnot.SeminormalEigenvalue R` over any `[Ring R] [CharZero R]`. -/
def seminormalEigenvalueAdd (R : Type*) [Ring R] [CharZero R] :
    QOU.BraidKnot.SeminormalEigenvalue R where
  eigenOfContent := fun c => (c : R)
  eigenOfContent_injective := Int.cast_injective

/-- Strict monotonicity of integer-exponent unit powers `n ↦ ((u ^ n : Rˣ) : R)` when `1 < u`
over any strict ordered commutative ring (`0` `[Field]` binders). -/
theorem units_zpow_strictMono {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u : Rˣ) (hu : 1 < (u : R)) :
    StrictMono (fun n : ℤ => (((u ^ n : Rˣ) : R))) := by
  have hupos : ∀ n : ℤ, 0 < (((u ^ n : Rˣ) : R)) := by
    intro n
    induction n using Int.induction_on with
    | zero => simp
    | succ k ih =>
        have hstep : (((u ^ ((k : ℤ) + 1) : Rˣ) : R)) = (((u ^ (k : ℤ) : Rˣ) : R)) * (u : R) := by
          rw [zpow_add, zpow_one, Units.val_mul]
        rw [hstep]
        have hu0 : 0 < (u : R) := lt_trans zero_lt_one hu
        exact mul_pos ih hu0
    | pred k ih =>
        have hmul : (((u ^ (-(k : ℤ) - 1) : Rˣ) : R)) * (u : R) = (((u ^ (-(k : ℤ)) : Rˣ) : R)) := by
          rw [← Units.val_mul, ← zpow_add_one, sub_add_cancel]
        have hu0 : 0 < (u : R) := lt_trans zero_lt_one hu
        by_contra hle
        push_neg at hle
        have hnp : (((u ^ (-(k : ℤ) - 1) : Rˣ) : R)) * (u : R) ≤ 0 :=
          mul_nonpos_of_nonpos_of_nonneg hle hu0.le
        rw [hmul] at hnp
        exact not_lt_of_ge hnp ih
  refine strictMono_int_of_lt_succ (fun n => ?_)
  have hstep : (((u ^ (n + 1) : Rˣ) : R)) = (((u ^ n : Rˣ) : R)) * (u : R) := by
    rw [zpow_add, zpow_one, Units.val_mul]
  rw [hstep]
  exact lt_mul_of_one_lt_right (hupos n) hu

/-- Multiplicative `H_n(q)` Jucys–Murphy content-eigenvalue realization
`c ↦ ((q ^ (2 * c) : Rˣ) : R)` of `QOU.BraidKnot.SeminormalEigenvalue R` over any strict ordered
commutative ring with `1 < q` (`0` `[Field]` binders). -/
def seminormalEigenvalueMul {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq : 1 < (q : R)) :
    QOU.BraidKnot.SeminormalEigenvalue R where
  eigenOfContent := fun c => (((q ^ (2 * c) : Rˣ) : R))
  eigenOfContent_injective := by
    have hsm : StrictMono (fun c : ℤ => (((q ^ (2 * c) : Rˣ) : R))) := by
      intro a b hab
      exact units_zpow_strictMono q hq (by omega)
    exact hsm.injective

/-- **Unconditional `[CommRing R]` cardinality identity for multiplicative JM eigenvalues (`0bt9`):**
for every nonempty `μ : YoungDiagram` and unit `q : Rˣ` with `1 < q`, the number of distinct
`q^{2 c(□)}` eigenvalues across `μ` equals `gbDepth μ`. -/
theorem card_multiplicative_jm_eigenvalues_eq_gbDepth
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [DecidableEq R]
    (q : Rˣ) (hq : 1 < (q : R)) (μ : YoungDiagram) (h : μ.cells.Nonempty) :
    (μ.cells.image (fun c => (((q ^ (2 * content c) : Rˣ) : R)))).card =
      QOU.BraidKnot.gbDepth μ := by
  letI : QOU.BraidKnot.SeminormalEigenvalue R := seminormalEigenvalueMul q hq
  exact QOU.BraidKnot.gbDepth_eq_card_eigen (K := R) μ h

end QOU.MathlibExt.YoungDiagramCells
