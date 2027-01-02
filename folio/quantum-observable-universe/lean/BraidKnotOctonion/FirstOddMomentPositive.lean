import HeckeTemperleyLieb.PlancherelFirstMoment.Positivity
import BraidKnotOctonion.HookSumClosedForm
import BraidKnotOctonion.SecondMomentKernelVanishes

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The first odd hook moment is positive for every `n ≥ 3`

`M₁(n) = Cov_Planch(n)(Σ h, Σ c²)` is the Plancherel covariance of the sum of the hook lengths and
the sum of the squared contents. In the kernel's integer encoding this is `scaledCov`, which is
`(n!)²` times the covariance. We prove

* `three_mul_scaledCov`: an exact finite formula for every `n = m + 3`,
  `3 · scaledCov n = n! · n(n-1)(n-2) · momentSum m`;
* `m1_pos`: `0 < scaledCov n` for every `n ≥ 3`.

`m1_pos_of_le_eight` in `YoungDiagramKernel.lean` is the same statement for `3 ≤ n ≤ 8`, by
enumeration. The proof here does not enumerate partitions and uses no bound that is not proved.
-/

namespace QOU.BraidsAndKnots.FirstOddMoment

open Finset
open QOU.BraidsAndKnots.YoungDiagramKernel
open QOU.BraidsAndKnots.YoungDiagramTransposeBridge
open QOU.PlancherelFirstMoment

/-! ## The list encoding and Young diagrams -/

theorem cells_ofRowLens (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) :
    (YoungDiagram.ofRowLens l hs.sortedGE).cells = cells l := by
  ext ⟨i, j⟩
  rw [mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_ofRowLens]
  constructor
  · rintro ⟨h, h'⟩
    simpa [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h] using h'
  · intro h
    by_cases hi : i < l.length
    · exact ⟨hi, by simpa [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi] using h⟩
    · simp [List.getD_eq_getElem?_getD, List.getElem?_eq_none (not_lt.1 hi)] at h

theorem rowLen_eq (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (i : ℕ) :
    (YoungDiagram.ofRowLens l hs.sortedGE).rowLen i = l.getD i 0 := by
  refine QOU.Mathlib.rowLen_eq_of_mem_iff fun j => ?_
  rw [← YoungDiagram.mem_cells, cells_ofRowLens l hs, mem_cells]

theorem colLen_eq (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) (j : ℕ) :
    (YoungDiagram.ofRowLens l hs.sortedGE).colLen j = (conj l).getD j 0 := by
  rw [← YoungDiagram.rowLen_transpose]
  refine QOU.Mathlib.rowLen_eq_of_mem_iff fun i => ?_
  rw [YoungDiagram.mem_transpose, Prod.swap, ← YoungDiagram.mem_cells, cells_ofRowLens l hs, mem_cells,
    conj_getD l hs, lt_countP_iff l hs]

/-- `hookSum` as a sum over the cells. -/
theorem hookSum_eq_sum_cells (l : List ℕ) :
    (hookSum l : ℤ) = ∑ p ∈ cells l,
      ((l.getD p.1 0 + (conj l).getD p.2 0 - p.2 - p.1 - 1 : ℕ) : ℤ) := by
  unfold hookSum cells
  rw [sum_biUnion (fun x _ y _ hxy => disjoint_left.mpr (by
      rintro p hp hq
      obtain ⟨j, _, rfl⟩ := mem_map.mp hp
      obtain ⟨j', _, h'⟩ := mem_map.mp hq
      exact hxy (by simpa using (congrArg Prod.fst h').symm)))]
  have hs : ∀ (n : ℕ) (f : ℕ → ℕ), (((List.range n).map f).sum : ℤ) = ∑ j ∈ range n, (f j : ℤ) := by
    intro n f
    rw [← Nat.cast_sum]
    congr 1
  rw [hs]
  refine sum_congr rfl fun i _ => ?_
  rw [hs, sum_map]
  rfl

/-- **The hook sum is `Σ (i + j + 1)`.** -/
theorem hookSum_eq_cellSum (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) :
    (hookSum l : ℤ) = cellSum (YoungDiagram.ofRowLens l hs.sortedGE) := by
  have h := QOU.BraidKnot.HookSum.sum_hookZ_eq (YoungDiagram.ofRowLens l hs.sortedGE)
  have e : cellSum (YoungDiagram.ofRowLens l hs.sortedGE) = ∑ c ∈ (YoungDiagram.ofRowLens l hs.sortedGE).cells,
      QOU.BraidKnot.PieceA.hookZ (YoungDiagram.ofRowLens l hs.sortedGE) c := by
    rw [h, cellSum, sum_add_distrib, sum_add_distrib, sum_const, nsmul_eq_mul, mul_one]
    ring
  rw [e, cells_ofRowLens l hs, hookSum_eq_sum_cells]
  refine sum_congr rfl fun p hp => ?_
  have hmem : p ∈ YoungDiagram.ofRowLens l hs.sortedGE := by
    rw [← YoungDiagram.mem_cells, cells_ofRowLens l hs]; exact hp
  have h1 := YoungDiagram.mem_iff_lt_rowLen.1
    (show (p.1, p.2) ∈ YoungDiagram.ofRowLens l hs.sortedGE from hmem)
  have h2 := YoungDiagram.mem_iff_lt_colLen.1
    (show (p.1, p.2) ∈ YoungDiagram.ofRowLens l hs.sortedGE from hmem)
  rw [QOU.BraidKnot.PieceA.hookZ, QOU.BraidKnot.PieceA.armZ, QOU.BraidKnot.PieceA.legZ]
  rw [rowLen_eq l hs] at h1 ⊢
  rw [colLen_eq l hs] at h2 ⊢
  omega

theorem contentSq_eq_sum_cont (l : List ℕ) (hs : l.Pairwise (· ≥ ·)) :
    contentSq l = ∑ x ∈ (YoungDiagram.ofRowLens l hs.sortedGE).cells, cont x ^ 2 := by
  rw [cells_ofRowLens l hs, contentSq_eq_csq]
  rfl

/-! ## The exact formula -/

theorem partsOf_nodup (k : ℕ) : (partsOf k).Nodup := partsFuel_nodup k k k

/-- Sums over the enumerated partitions are sums over the Young diagrams. -/
theorem sum_partsOf (k : ℕ) (F : ℕ → ℤ → ℤ → ℤ) :
    ((partsOf k).map fun l => F (sytDim l) (hookSum l) (contentSq l)).sum =
      ∑ μ : {μ : YoungDiagram // μ.cells.card = k},
        F (QOU.Mathlib.numStandardYoungTableaux μ.1) (cellSum μ.1)
          (∑ x ∈ μ.1.cells, cont x ^ 2) := by
  rw [← List.sum_toFinset _ (partsOf_nodup k),
    PlancherelNormalisation.sum_toFinset_eq_sum_natPartition k
      (fun l => F (sytDim l) (hookSum l) (contentSq l))]
  refine Fintype.sum_equiv (QOU.BraidKnot.SpechtClassification.partitionEquivYoungIndex k) _ _
    fun p => ?_
  have h := PlancherelNormalisation.numSYT_diagram_eq_sytDim k p
  rw [← h, hookSum_eq_cellSum _ (Multiset.pairwise_sort _ _),
    contentSq_eq_sum_cont _ (Multiset.pairwise_sort _ _),
    QOU.BraidKnot.SYTEncodingBridge.numSYT_eq_numStandardYoungTableaux]
  rfl

/-- **The exact formula for the first odd moment**, for every `n = m + 3`. -/
-- Ref: [kerov1993], [fulman2005] (the covariance); the closed formula is derived here
theorem three_mul_scaledCov (m : ℕ) :
    3 * scaledCov (m + 3) (fun l => (hookSum l : ℤ)) contentSq =
      (m + 3).factorial * ((m + 3) * (m + 2) * (m + 1)) * momentSum m := by
  have hC : ((partsOf (m + 3)).map fun l => (sytDim l : ℤ) ^ 2 * contentSq l).sum =
      (m + 3).factorial * ((m + 3).choose 2 : ℤ) := by
    rw [← SecondMomentKernelVanishes.sum_sytDim_sq_contentSq,
      List.sum_toFinset _ (partsOf_nodup _)]
    exact congrArg List.sum (List.map_congr_left fun l _ => mul_comm _ _)
  have hc : (2 : ℤ) * ((m + 3).choose 2 : ℤ) = (m + 3) * (m + 2) := by
    have h2 := Nat.choose_two_right (m + 3)
    have h3 : 2 * (m + 3).choose 2 = (m + 3) * (m + 2) := by
      rw [h2]
      exact Nat.mul_div_cancel' (by
        simpa [mul_comm] using (Nat.even_mul_succ_self (m + 2)).two_dvd)
    exact_mod_cast h3
  have h := sum_hook_content m
  unfold scaledCov
  rw [hC, sum_partsOf (m + 3) fun d H W => (d : ℤ) ^ 2 * H * W,
    sum_partsOf (m + 3) fun d H _ => (d : ℤ) ^ 2 * H]
  have e : ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      (QOU.Mathlib.numStandardYoungTableaux μ.1 : ℤ) ^ 2 * cellSum μ.1 *
        (6 * ∑ x ∈ μ.1.cells, cont x ^ 2 - 3 * (m + 3) * (m + 2)) =
      6 * ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
        (QOU.Mathlib.numStandardYoungTableaux μ.1 : ℤ) ^ 2 * cellSum μ.1 *
          ∑ x ∈ μ.1.cells, cont x ^ 2 -
      3 * (m + 3) * (m + 2) * ∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
        (QOU.Mathlib.numStandardYoungTableaux μ.1 : ℤ) ^ 2 * cellSum μ.1 := by
    rw [mul_sum, mul_sum, ← sum_sub_distrib]
    exact sum_congr rfl fun μ _ => by ring
  rw [e] at h
  refine mul_left_cancel₀ (two_ne_zero (α := ℤ)) ?_
  linear_combination ((m + 3).factorial : ℤ) * h - 3 * (m + 3).factorial *
    (∑ μ : {μ : YoungDiagram // μ.cells.card = m + 3},
      (QOU.Mathlib.numStandardYoungTableaux μ.1 : ℤ) ^ 2 * cellSum μ.1) * hc

/-- **`M₁(n) > 0` for every `n ≥ 3`.** -/
-- Ref: [kerov1993], [fulman2005] (the covariance); positivity for all `n` is proved here
theorem m1_pos (k : ℕ) (hk : 3 ≤ k) :
    0 < scaledCov k (fun l => (hookSum l : ℤ)) contentSq := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 3 := ⟨k - 3, by omega⟩
  have h := three_mul_scaledCov m
  have h1 := momentSum_pos m
  have h2 : 0 < 3 * scaledCov (m + 3) (fun l => (hookSum l : ℤ)) contentSq := by
    rw [h]; positivity
  linarith

end QOU.BraidsAndKnots.FirstOddMoment
