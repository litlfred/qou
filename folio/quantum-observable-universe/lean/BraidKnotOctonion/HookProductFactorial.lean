/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.HookLengthFormula
import BraidKnotOctonion.QPlancherelLowerRows
import HeckeTemperleyLieb.PlancherelWeightBar
import HeckeTemperleyLieb.SpechtClassification
import Mathlib.Combinatorics.Enumerative.Composition

/-!
# Lower bounds for the hook product by factorials

Content block:
[`prop:classical-share-limit`](../../mass-archimedean-realisation/classical-share-limit.md).

Let `H(μ)` be the product of the hook lengths of a diagram `μ` with `n` cells.

* `factorial_le_hooks_sq`: `n! ≤ H(μ)²`, since `dim μ · H(μ) = n!` and `dim μ ≤ H(μ)`. The second
  inequality says that no diagram has Plancherel measure larger than one.
* `factorial_mul_hooks_dropRows_le`: a first row of `b` cells has hook product at least `b!`, and
  the other rows keep their hooks.
* `factorial_mul_factorial_le`: so `b! n! ≤ 2^n H(μ)²` for the length `b` of the first row or of the
  first column.
* `card_partitionIndex_le`: there are at most `2^n` diagrams with `n` cells.
-/

set_option autoImplicit false

namespace QOU.HookProductFactorial

open Finset QOU.SchurWeyl QOU.QPlancherelProcess
open QOU.QPlancherelLowerRows (dropRows mem_dropRows hook_dropRows)
open QOU.QBeta.WenzlWeight (hook nPart)
open QOU.BraidKnot.SpechtClassification (PartitionIndex partitionEquivYoungIndex)
open YoungDiagram (mem_iff_lt_rowLen mem_iff_lt_colLen mem_cells)

/-- The product of the hook lengths. -/
def hooks (μ : YoungDiagram) : ℕ := ∏ c ∈ μ.cells, hookLength μ c

theorem hooks_pos (μ : YoungDiagram) : 0 < hooks μ := prod_pos fun _ hc => hookLength_pos hc

theorem hooks_transpose (μ : YoungDiagram) : hooks μ.transpose = hooks μ := by
  have h := PlancherelWeightBar.hookProd_transpose (1 : ℤ) 1 μ
  simp only [PlancherelWeightBar.hookProd, PlancherelWeightBar.qInt, one_pow, mul_one, sum_const,
    card_range, nsmul_eq_mul] at h
  exact_mod_cast h

/-- The hook length formula. -/
theorem num_mul_hooks (μ : YoungDiagram) :
    QOU.Mathlib.numStandardYoungTableaux μ * hooks μ = μ.cells.card.factorial := by
  rw [← QOU.Mathlib.numStandardYoungTableaux_mul_hookLengthProduct, YoungDiagram.hookLengthProduct,
    hooks]
  refine congrArg _ (prod_congr rfl fun c hc => ?_)
  have h1 := mem_iff_lt_rowLen.1 (show (c.1, c.2) ∈ μ from (mem_cells _).1 hc)
  have h2 := mem_iff_lt_colLen.1 (show (c.1, c.2) ∈ μ from (mem_cells _).1 hc)
  rw [hookLength_eq_hook hc, hook, YoungDiagram.hookLength, YoungDiagram.armLength,
    YoungDiagram.legLength]
  omega

/-- The Plancherel measure of a diagram is at most one: `dim μ ≤ H(μ)`. -/
theorem num_le_hooks (μ : YoungDiagram) : QOU.Mathlib.numStandardYoungTableaux μ ≤ hooks μ := by
  obtain ⟨q, h1⟩ : ∃ q : ℚ, q = 1 := ⟨1, rfl⟩
  have hq : ∀ n, 0 < n → IsUnit (qnum q n) := fun n hn => by
    simpa [qnum, h1] using hn.ne'
  have hH : hookProd q μ = hooks μ := by simp [hookProd, hooks, qnum, h1]
  have h0 : 0 < q := h1 ▸ one_pos
  have key : ∀ ν : YoungDiagram, qPlancherel q ν * hookProd q ν =
      QOU.Mathlib.numStandardYoungTableaux ν := fun ν => by
    have h := Ring.inverse_mul_cancel _ (isUnit_hookProd hq ν)
    have h' : q ^ nPart ν = 1 := by rw [h1, one_pow]
    rw [qPlancherel_eq hq, h', one_mul, mul_right_comm, h, one_mul]
  have hs := (feray_meliot_proposition_2_1 hq μ.cells.card).2.2
  have h2 : qPlancherel q μ ≤ 1 := by
    refine le_of_le_of_eq ?_ hs
    have hn : ∀ ν : Level μ.cells.card, 0 ≤ qPlancherel q ν.1 := fun ν =>
      nonneg_of_mul_nonneg_left (b := hookProd q ν.1) (by rw [key]; exact Nat.cast_nonneg _)
        (hookProd_pos h0 ν.1)
    generalize hF : (fun ν : Level μ.cells.card => qPlancherel q ν.1) = F at hn
    have hμ : qPlancherel q μ = F ⟨μ, rfl⟩ := by rw [← hF]
    rw [hμ]
    exact single_le_sum (fun ν _ => by rw [← hF]; exact hn ν) (@mem_univ _ (_) _)
  have h3 := mul_le_mul_of_nonneg_right h2 (hookProd_pos h0 μ).le
  rw [key, one_mul, hH] at h3
  exact Nat.cast_le.1 h3

theorem factorial_le_hooks_sq (μ : YoungDiagram) : μ.cells.card.factorial ≤ hooks μ ^ 2 := by
  rw [← num_mul_hooks, sq]
  exact Nat.mul_le_mul_right _ (num_le_hooks μ)

/-- The first row, and the cells below it. -/
theorem cells_eq (μ : YoungDiagram) :
    μ.cells = (range (μ.rowLen 0)).map ⟨fun j => (0, j), fun i j h => congrArg Prod.snd h⟩ ∪
      (dropRows 1 μ).cells.map ⟨fun x => (x.1 + 1, x.2), fun x y h => by
        simpa [Prod.ext_iff] using h⟩ := by
  ext ⟨i, j⟩
  rw [mem_union, mem_map, mem_map, mem_cells]
  constructor
  · intro h
    rcases i with _ | i
    · exact Or.inl ⟨j, mem_range.2 (mem_iff_lt_rowLen.1 h), rfl⟩
    · exact Or.inr ⟨(i, j), (mem_cells _).2 (mem_dropRows.2 h), rfl⟩
  · rintro (⟨a, ha, h⟩ | ⟨x, hx, h⟩)
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
      exact mem_iff_lt_rowLen.2 (mem_range.1 ha)
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h
      exact mem_dropRows.1 ((mem_cells _).1 hx)

theorem disjoint_cells (μ : YoungDiagram) :
    Disjoint ((range (μ.rowLen 0)).map ⟨fun j => (0, j), fun i j h => congrArg Prod.snd h⟩)
      ((dropRows 1 μ).cells.map ⟨fun x : ℕ × ℕ => (x.1 + 1, x.2), fun x y h => by
        simpa [Prod.ext_iff] using h⟩) := by
  refine disjoint_left.2 fun x h1 h2 => ?_
  obtain ⟨a, -, rfl⟩ := mem_map.1 h1
  obtain ⟨y, -, h⟩ := mem_map.1 h2
  exact absurd (congrArg Prod.fst h) (Nat.succ_ne_zero _)

theorem card_dropRows (μ : YoungDiagram) :
    μ.rowLen 0 + (dropRows 1 μ).cells.card = μ.cells.card := by
  conv_rhs => rw [cells_eq μ, card_union_of_disjoint (disjoint_cells μ), card_map, card_map,
    card_range]

theorem factorial_mul_hooks_dropRows_le (μ : YoungDiagram) :
    (μ.rowLen 0).factorial * hooks (dropRows 1 μ) ≤ hooks μ := by
  have h : hooks μ = (∏ j ∈ range (μ.rowLen 0), hookLength μ (0, j)) *
      ∏ x ∈ (dropRows 1 μ).cells, hookLength μ (x.1 + 1, x.2) := by
    rw [hooks]
    conv_lhs => rw [cells_eq μ]
    rw [prod_union (disjoint_cells μ), prod_map, prod_map]
    rfl
  rw [h]
  refine Nat.mul_le_mul ?_ (prod_congr rfl fun x hx => ?_).le
  · rw [← prod_range_add_one_eq_factorial, ← prod_range_reflect]
    refine prod_le_prod' fun j hj => ?_
    have hj := mem_range.1 hj
    have hm : ((0, j) : ℕ × ℕ) ∈ μ := mem_iff_lt_rowLen.2 hj
    have := mem_iff_lt_colLen.1 hm
    rw [hookLength_eq_hook ((mem_cells _).2 hm), hook]
    dsimp only
    omega
  · rw [hookLength_eq_hook hx, hook_dropRows,
      hookLength_eq_hook ((mem_cells _).2 (mem_dropRows.1 ((mem_cells _).1 hx)))]

theorem factorial_mul_factorial_le_row (μ : YoungDiagram) :
    (μ.rowLen 0).factorial * μ.cells.card.factorial ≤ 2 ^ μ.cells.card * hooks μ ^ 2 := by
  have h1 := factorial_le_hooks_sq (dropRows 1 μ)
  have h2 := Nat.pow_le_pow_left (factorial_mul_hooks_dropRows_le μ) 2
  have h3 := card_dropRows μ
  set b := μ.rowLen 0
  set c := (dropRows 1 μ).cells.card
  have h4 : (b + c).factorial ≤ 2 ^ (b + c) * (b.factorial * c.factorial) := by
    rw [← Nat.add_choose_mul_factorial_mul_factorial, mul_assoc]
    exact Nat.mul_le_mul_right _ (Nat.choose_le_two_pow _ _)
  rw [← h3]
  calc b.factorial * (b + c).factorial
      ≤ b.factorial * (2 ^ (b + c) * (b.factorial * hooks (dropRows 1 μ) ^ 2)) :=
        Nat.mul_le_mul_left _ (h4.trans (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ h1)))
    _ = 2 ^ (b + c) * (b.factorial * hooks (dropRows 1 μ)) ^ 2 := by ring
    _ ≤ _ := Nat.mul_le_mul_left _ h2

/-- `b! n! ≤ 2^n H(μ)²` for every `b` for which `μ` has a cell in a row or column with the number
`b - 1`. -/
theorem factorial_mul_factorial_le {μ : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ μ.cells) {b : ℕ}
    (hb : b ≤ x.1 + 1 ∨ b ≤ x.2 + 1) :
    b.factorial * μ.cells.card.factorial ≤ 2 ^ μ.cells.card * hooks μ ^ 2 := by
  have key : ∀ (ν : YoungDiagram) (y : ℕ × ℕ), y ∈ ν.cells → b ≤ y.2 + 1 →
      b.factorial * ν.cells.card.factorial ≤ 2 ^ ν.cells.card * hooks ν ^ 2 := by
    intro ν y hy hb
    have h : ((0, y.2) : ℕ × ℕ) ∈ ν := ν.up_left_mem (Nat.zero_le _) le_rfl ((mem_cells _).1 hy)
    refine (Nat.mul_le_mul_right _ (Nat.factorial_le ?_)).trans (factorial_mul_factorial_le_row ν)
    exact hb.trans (mem_iff_lt_rowLen.1 h)
  rcases hb with hb | hb
  · have h := key μ.transpose x.swap ((mem_cells _).2 (YoungDiagram.mem_transpose.2 ?_)) hb
    · rwa [hooks_transpose, PlancherelWeightBar.card_cells_transpose] at h
    · exact (mem_cells _).1 hx
  · exact key μ x hx hb

theorem card_partitionIndex_le (n : ℕ) : Fintype.card (PartitionIndex n) ≤ 2 ^ n := by
  rw [← Fintype.card_congr (partitionEquivYoungIndex n)]
  refine (Fintype.card_le_of_surjective _ Nat.Partition.ofComposition_surj).trans ?_
  rw [composition_card]
  exact Nat.pow_le_pow_right two_pos (Nat.sub_le _ _)

end QOU.HookProductFactorial
