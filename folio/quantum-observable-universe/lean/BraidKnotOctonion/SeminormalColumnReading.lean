/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.MurphyXSigmaEigen
import BraidKnotOctonion.HeckeCellularYoungBridge
import HeckeTemperleyLieb.SeminormalCharacterConnector
import HeckeTemperleyLieb.SytRowSuperstandard

/-!
# The column-reading tableau of `ν'` and its seminormal vector

Step 2 of the ring-level Specht form (issue #20185). Let `ν` be a partition of `n + 1` and `c` its
row composition, whose blocks are the rows of `ν`. The **column-reading tableau** `t₀` of the
transposed shape `ν'` writes `1, …, ν₁` down its first column, the next `ν₂` entries down the
second, and so on: it is the transpose of the row-reading tableau of `ν`.

* `cellOf_colReading`: the entry `e` of `t₀` sits in column `j` and row `e − 1 − (ν₁ + ⋯ + ν_j)`,
  where `j` is the block of the label `e − 1` in `c`.
* `sameCol_colReading`: so two entries `k`, `k + 1` of one block of `c` share a column of `t₀`.
* `genMat_mulVec_single_colReading`: hence the seminormal matrix of every in-block `σ_k` sends the
  basis vector `e_{t₀}` to `a(−1) e_{t₀}`: the swap of `k` and `k + 1` is not admissible, and the
  axial distance is `−1`.

Ring-first: any commutative ring.

-- Ref: [ram1997] A. Ram, Proc. LMS 75 (1997), §4 (the seminormal form)
-/

namespace QOU.BraidKnot.SeminormalColumnReading

-- One `Fintype` instance on standard tableaux: the one `seminormalRepEndOf` is stated with.
attribute [-instance] QOU.BraidKnot.SeminormalCharacterConnector.instFintypeSYT

open QOU.SchurWeyl QOU.SchurWeyl.TableauCells QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.Seminormal
open QOU.BraidKnot.MurphyXSigmaEigen (compBlk)
open QOU.BraidKnot.HeckeCellularYoungBridge (rowComp sizeUpTo_rowComp)

variable {n : ℕ} (ν : YoungDiagram) (hν : Specht.nOf ν = n + 1)

/-- **The column-reading tableau** of `ν'`: the transpose of the row-reading tableau of `ν`. -/
noncomputable def colReading : QOU.Mathlib.StandardYoungTableau ν.transpose :=
  SeminormalCharacterConnector.transpose (rowSuperstandardStd ν)

theorem colReading_entry (i j : ℕ) :
    (colReading ν).entry i j = rowSuperstandardEntry ν j i := rfl

include hν in
theorem card_transpose : ν.transpose.cells.card = n + 1 := by
  rw [SeminormalCharacterConnector.transpose_cells_card]; exact hν

include hν in
/-- **Where the entry `e` sits**: column `j`, the block of `e − 1`, and row
`e − 1 − (ν₁ + ⋯ + ν_j)`. -/
theorem cellOf_colReading {e : ℕ} (he1 : 1 ≤ e) (he : e ≤ n + 1) :
    cellOf (colReading ν) e
      = (e - 1 - rowPrefix ν (compBlk (rowComp ν hν) e),
          compBlk (rowComp ν hν) e) := by
  set c := rowComp ν hν
  have hlt : e - 1 < n + 1 := by omega
  have hb : compBlk c e = (c.index ⟨e - 1, hlt⟩ : ℕ) := by
    unfold compBlk; rw [dif_pos hlt]
  have h1 : c.sizeUpTo (c.index ⟨e - 1, hlt⟩ : ℕ) ≤ e - 1 := c.sizeUpTo_index_le ⟨e - 1, hlt⟩
  have h2 : e - 1 < c.sizeUpTo ((c.index ⟨e - 1, hlt⟩ : ℕ) + 1) :=
    c.lt_sizeUpTo_index_succ ⟨e - 1, hlt⟩
  rw [← hb, sizeUpTo_rowComp] at h1
  rw [← hb, sizeUpTo_rowComp, rowPrefix_succ] at h2
  set j := compBlk c e
  have hmem : (j, e - 1 - rowPrefix ν j) ∈ ν := by
    rw [YoungDiagram.mem_iff_lt_rowLen]; omega
  refine cellOf_unique (colReading ν) ?_ ?_
  · rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose]; exact hmem
  · rw [colReading_entry]
    dsimp only
    rw [rowSuperstandardEntry, if_pos hmem]
    omega

include hν in
/-- **Two entries of one block share a column of `t₀`.** -/
theorem sameCol_colReading {k : ℕ} (hk : 1 ≤ k) (hkn : k + 1 ≤ n + 1)
    (hb : compBlk (rowComp ν hν) k = compBlk (rowComp ν hν) (k + 1)) :
    (cellOf (colReading ν) k).2 = (cellOf (colReading ν) (k + 1)).2 := by
  rw [cellOf_colReading ν hν hk (by omega), cellOf_colReading ν hν (by omega) hkn]
  exact hb

variable {K : Type*} [CommRing K] (q : K)

include hν in
/-- **`σ_k e_{t₀} = a(−1) e_{t₀}`** for every in-block `k`. -/
theorem genMat_mulVec_single_colReading [DecidableEq K] {k : ℕ} (hk : 1 ≤ k)
    (hkn : k + 1 ≤ ν.transpose.cells.card)
    (hb : compBlk (rowComp ν hν) k = compBlk (rowComp ν hν) (k + 1)) :
    (genMat q k hk hkn).mulVec (Pi.single (colReading ν) 1)
      = seminormalParam q (-1) • (Pi.single (colReading ν) 1 : QOU.Mathlib.StandardYoungTableau ν.transpose → K) := by
  have hcard := card_transpose ν hν
  have hcol := sameCol_colReading ν hν hk (by omega) hb
  have hadm : ¬ SwapAdmissible (colReading ν) k := fun h => h.2 hcol
  have hin0 : k ∈ Set.Icc 1 ν.transpose.cells.card := ⟨hk, by omega⟩
  have hin1 : k + 1 ∈ Set.Icc 1 ν.transpose.cells.card := ⟨by omega, hkn⟩
  obtain ⟨hm0, he0⟩ := cellOf_spec (colReading ν) hin0
  obtain ⟨hm1, he1⟩ := cellOf_spec (colReading ν) hin1
  rw [YoungDiagram.mem_cells] at hm0 hm1
  have hm1' : ((cellOf (colReading ν) (k + 1)).1, (cellOf (colReading ν) k).2) ∈ ν.transpose := by
    rw [hcol]; exact hm1
  have he1' : (colReading ν).entry (cellOf (colReading ν) (k + 1)).1
      (cellOf (colReading ν) k).2 = k + 1 := by rw [hcol]; exact he1
  have hd : axialDist (colReading ν) k = -1 := axialDist_of_sameCol _ hm0 hm1' he0 he1'
  funext T'
  change ∑ T, genMat q k hk hkn T' T
    * (Pi.single (colReading ν) (1 : K) : QOU.Mathlib.StandardYoungTableau ν.transpose → K) T = _
  rw [Finset.sum_eq_single (colReading ν)]
  · by_cases hT : T' = colReading ν
    · subst hT
      rw [genMat_diag, hd]
      simp
    · rw [genMat_of_not_admissible q k hk hkn hT hadm]
      simp [hT]
  · intro T _ hT
    simp [hT]
  · intro h; exact absurd (Finset.mem_univ _) h

end QOU.BraidKnot.SeminormalColumnReading
