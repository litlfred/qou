import BraidKnotOctonion.HeckeCellularGarnirComposition
import BraidKnotOctonion.GarnirShapeCard

/-!
# The Garnir composition sorts to the Garnir shape

Bean `qou-4lft`, on the Murphy-basis route of bean `qou-phir` (issue #13014). Mathas' Lemma 3.14
needs `x_γ`, for `γ` the Garnir composition of a node of `λ`, to generate the same two-sided
ideal as `x_G`, for `G` the Garnir shape. `CompositionIdeal.exists_xComp_swap` does that once
there is a `BlockMatch` between the two: a bijection of blocks preserving sizes. This file
builds one.

The Garnir composition is defined from a monotone key (`HeckeCellularGarnirComposition`), so its
list of blocks is not given directly. What is given is which positions share a block
(`index_garnirComposition_eq_iff`). So the proof goes through a second composition `γ'`, the
list `garnirComp μ i j` with its zero entries removed:

1. `γ'` and `γ` put the same positions in the same block (`index_garnirSorted_eq_iff`), so
   their Young subgroups agree. Two positions `X ≤ Y` share a block of a composition exactly when
   no partial sum lies in `(X, Y]`, and the partial sums of `γ'` are the partial sums of
   `garnirComp`, which are the row prefixes of `λ` with the two ends of the Garnir belt added and
   the row prefix inside the belt removed.
2. The blocks of `γ'` are a reordering of the rows of `G`: both are lists of positive integers
   with the same number of entries above every threshold `m` (`perm_of_countP_lt`), which for `G`
   is its column length `colLen m` (`PartitionOfComposition.colLen_ofComposition`).
3. A reordering of block lists gives a `BlockMatch` (`blockMatchOfPerm`), fibre by fibre over the
   block sizes.
-/

namespace QOU.BraidKnot.GarnirCompositionSort

open Equiv
open QOU.BraidKnot.CompositionYoung QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.HeckeCellularGarnirComposition QOU.BraidKnot.HeckeCellularCompositionKey
open QOU.BraidKnot.GarnirShape QOU.BraidKnot.PartitionOfComposition

/-! ### 1. Lists of positive integers, compared through counts -/

theorem countP_lt_eq_add_count (L : List ℕ) (v : ℕ) :
    L.countP (fun x => decide (v < x))
      = L.countP (fun x => decide (v + 1 < x)) + L.count (v + 1) := by
  induction L with
  | nil => simp
  | cons a L ih =>
    rw [List.countP_cons, List.countP_cons, List.count_cons, ih]
    by_cases h1 : v + 1 < a
    · have h2 : v < a := by omega
      have h3 : ¬ a = v + 1 := by omega
      simp [h1, h2, h3]; omega
    · by_cases h3 : a = v + 1
      · subst h3; simp; omega
      · have h2 : ¬ v < a := by omega
        simp [h1, h2, h3]

/-- **Two lists of positive integers with the same number of entries above every threshold are
reorderings of each other.** -/
theorem perm_of_countP_lt {L₁ L₂ : List ℕ} (h₁ : ∀ x ∈ L₁, 0 < x) (h₂ : ∀ x ∈ L₂, 0 < x)
    (h : ∀ m, L₁.countP (fun x => decide (m < x)) = L₂.countP (fun x => decide (m < x))) :
    L₁.Perm L₂ := by
  rw [List.perm_iff_count]
  intro v
  cases v with
  | zero =>
      rw [List.count_eq_zero.2 (fun hm => (h₁ 0 hm).ne' rfl),
        List.count_eq_zero.2 (fun hm => (h₂ 0 hm).ne' rfl)]
  | succ v =>
      have e1 := countP_lt_eq_add_count L₁ v
      have e2 := countP_lt_eq_add_count L₂ v
      have := h v
      have := h (v + 1)
      omega

/-- The number of positions of a list holding the value `v` is its count. -/
theorem card_fiber_eq_count (L : List ℕ) (v : ℕ) :
    Fintype.card {i : Fin L.length // L.get i = v} = L.count v := by
  rw [Fintype.card_subtype]
  exact Fin.card_filter_univ_eq_vector_get_eq_count v (⟨L, rfl⟩ : List.Vector ℕ L.length)

/-- **A reordering of the block lists gives a block matching.** Fibre by fibre over the block
sizes, the two sets of block indices have the same size. -/
noncomputable def blockMatchOfPerm {N : ℕ} {c c' : Composition N}
    (hp : c'.blocks.Perm c.blocks) : BlockMatch c c' where
  toEquiv := Equiv.ofFiberEquiv (f := c'.blocksFun) (g := c.blocksFun) fun v =>
    Fintype.equivOfCardEq (by
      have h1 : Fintype.card {a // c'.blocksFun a = v} = c'.blocks.count v :=
        card_fiber_eq_count c'.blocks v
      have h2 : Fintype.card {b // c.blocksFun b = v} = c.blocks.count v :=
        card_fiber_eq_count c.blocks v
      rw [h1, h2, hp.count_eq])
  size i := (Equiv.ofFiberEquiv_map _ i).symm

/-! ### 2. Prefix sums -/

/-- Removing zero entries does not change the set of prefix sums. -/
theorem exists_sum_take_filter_iff (L : List ℕ) (s : ℕ) :
    (∃ k, ((L.filter (fun x => decide (0 < x))).take k).sum = s) ↔
      ∃ k, (L.take k).sum = s := by
  induction L generalizing s with
  | nil => simp
  | cons a L ih =>
    by_cases ha : 0 < a
    · rw [List.filter_cons_of_pos (by simpa using ha)]
      constructor
      · rintro ⟨k, hk⟩
        cases k with
        | zero => exact ⟨0, by simpa using hk⟩
        | succ k =>
          simp only [List.take_succ_cons, List.sum_cons] at hk
          obtain ⟨k', hk'⟩ := (ih (s - a)).1 ⟨k, by omega⟩
          refine ⟨k' + 1, ?_⟩
          simp only [List.take_succ_cons, List.sum_cons]
          omega
      · rintro ⟨k, hk⟩
        cases k with
        | zero => exact ⟨0, by simpa using hk⟩
        | succ k =>
          simp only [List.take_succ_cons, List.sum_cons] at hk
          obtain ⟨k', hk'⟩ := (ih (s - a)).2 ⟨k, by omega⟩
          refine ⟨k' + 1, ?_⟩
          simp only [List.take_succ_cons, List.sum_cons]
          omega
    · have ha0 : a = 0 := by omega
      rw [List.filter_cons_of_neg (by simpa using ha)]
      constructor
      · rintro ⟨k, hk⟩
        obtain ⟨k', hk'⟩ := (ih s).1 ⟨k, hk⟩
        refine ⟨k' + 1, ?_⟩
        simp only [List.take_succ_cons, List.sum_cons, ha0, zero_add]
        exact hk'
      · rintro ⟨k, hk⟩
        cases k with
        | zero => exact (ih s).2 ⟨0, hk⟩
        | succ k =>
          simp only [List.take_succ_cons, List.sum_cons, ha0, zero_add] at hk
          exact (ih s).2 ⟨k, hk⟩

theorem sum_filter_pos (L : List ℕ) : (L.filter (fun x => decide (0 < x))).sum = L.sum := by
  induction L with
  | nil => simp
  | cons a L ih =>
    by_cases ha : 0 < a
    · rw [List.filter_cons_of_pos (by simpa using ha), List.sum_cons, List.sum_cons, ih]
    · rw [List.filter_cons_of_neg (by simpa using ha), List.sum_cons, ih]
      omega

variable {μ : YoungDiagram} {n i j : ℕ}

/-- The prefix sums of the row lengths are `rowPrefix`. -/
theorem sum_take_rowLens (k : ℕ) : (μ.rowLens.take k).sum = rowPrefix μ k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [rowPrefix_succ, ← ih]
    by_cases hk : k < μ.rowLens.length
    · rw [List.sum_take_succ _ _ hk, YoungDiagram.get_rowLens]
    · rw [List.take_of_length_le (by omega), List.take_of_length_le (by omega)]
      have : μ.rowLen k = 0 := by
        rw [YoungDiagram.length_rowLens] at hk
        by_contra hne
        have hmem : (k, 0) ∈ μ := YoungDiagram.mem_iff_lt_rowLen.2 (by omega)
        have := YoungDiagram.mem_iff_lt_colLen.1 hmem
        omega
      omega

section Garnir

variable (hg : (i + 1, j) ∈ μ)
include hg

theorem length_take_rowLens : (μ.rowLens.take i).length = i := by
  have := succ_lt_length_rowLens hg
  rw [List.length_take]; omega

/-- The prefix sums of `garnirComp`: one formula on each range. -/
theorem sum_take_garnirComp (k : ℕ) :
    ((garnirComp μ i j).take k).sum
      = rowPrefix μ (min k i)
        + (([j, μ.rowLen i + 1, μ.rowLen (i + 1) - j - 1].take (k - i)).sum)
        + (rowPrefix μ (i + 2 + (k - (i + 3))) - rowPrefix μ (i + 2)) := by
  have hA := length_take_rowLens hg
  have hlen := succ_lt_length_rowLens hg
  unfold garnirComp
  rw [List.take_append, List.take_append, List.sum_append,
    List.sum_append, List.take_take, sum_take_rowLens, List.length_append, hA]
  simp only [List.length_cons, List.length_nil, Nat.sub_sub]
  rw [show (0 + 1 + 1 + 1 : ℕ) = 3 from rfl]
  -- the tail of the row lengths
  have hsplit := sum_take_rowLens (μ := μ) (i + 2 + (k - (i + 3)))
  rw [List.take_add, List.sum_append, sum_take_rowLens] at hsplit
  rw [min_comm]
  omega

theorem sum_take_garnirComp_le {k : ℕ} (hk : k ≤ i) :
    ((garnirComp μ i j).take k).sum = rowPrefix μ k := by
  rw [sum_take_garnirComp hg, min_eq_left hk, show k - i = 0 by omega,
    show k - (i + 3) = 0 by omega]
  simp

theorem sum_take_garnirComp_belt₁ :
    ((garnirComp μ i j).take (i + 1)).sum = rowPrefix μ i + j := by
  rw [sum_take_garnirComp hg, min_eq_right (by omega), show i + 1 - i = 1 by omega,
    show i + 1 - (i + 3) = 0 by omega]
  simp

theorem sum_take_garnirComp_belt₂ :
    ((garnirComp μ i j).take (i + 2)).sum = rowPrefix μ i + j + (μ.rowLen i + 1) := by
  rw [sum_take_garnirComp hg, min_eq_right (by omega), show i + 2 - i = 2 by omega,
    show i + 2 - (i + 3) = 0 by omega]
  simp; omega

theorem sum_take_garnirComp_ge (m : ℕ) :
    ((garnirComp μ i j).take (i + 3 + m)).sum = rowPrefix μ (i + 2 + m) := by
  have hj : j < μ.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 hg
  have p1 := rowPrefix_succ μ i
  have p2 : rowPrefix μ (i + 2) = rowPrefix μ (i + 1) + μ.rowLen (i + 1) :=
    rowPrefix_succ μ (i + 1)
  have hmono := rowPrefix_mono μ (show i + 2 ≤ i + 2 + m by omega)
  rw [sum_take_garnirComp hg, min_eq_right (by omega), show i + 3 + m - i = 3 + m by omega,
    show i + 3 + m - (i + 3) = m by omega, List.take_of_length_le (by simp)]
  simp only [List.sum_cons, List.sum_nil]
  omega

end Garnir

/-! ### 3. Same block, through partial sums -/

/-- Two positions `X ≤ Y` share a block exactly when no partial sum lies in `(X, Y]`. -/
theorem index_eq_iff_forall {N : ℕ} (c : Composition N) {X Y : Fin N} (hXY : X ≤ Y) :
    c.index X = c.index Y ↔ ∀ k, ¬ ((X : ℕ) < c.sizeUpTo k ∧ c.sizeUpTo k ≤ Y) := by
  rw [index_eq_iff_of_le c hXY]
  refine ⟨fun h k hk => ?_, fun h k _ => h k⟩
  by_cases hkl : k ≤ c.length
  · exact h k hkl hk
  · rw [Composition.sizeUpTo_ofLength_le _ _ (by omega)] at hk
    have := Y.2
    omega

section Garnir

variable (h : Specht.nOf μ = n + 1) (hg : (i + 1, j) ∈ μ)

/-- **The sorted-free Garnir composition** `γ'`: `garnirComp` with its zero entries removed. -/
def garnirSorted : Composition (n + 1) where
  blocks := (garnirComp μ i j).filter (fun x => decide (0 < x))
  blocks_pos := by
    intro x hx
    simpa using (List.mem_filter.1 hx).2
  blocks_sum := by
    rw [sum_filter_pos, QOU.BraidKnot.GarnirShapeCard.sum_garnirComp hg, rowLens_sum, h]

/-- Positions in the same row of `λ`, through `rowPrefix`. -/
theorem rowOf_eq_iff {X Y : Fin (n + 1)} (hXY : X ≤ Y) :
    rowOf h X = rowOf h Y ↔ ∀ k, ¬ ((X : ℕ) < rowPrefix μ k ∧ rowPrefix μ k ≤ Y) := by
  rw [rowOf, rowOf, ← Fin.ext_iff, index_eq_iff_forall _ hXY]
  simp only [sizeUpTo_rowComp]

/-- Positions in the same block of `γ'`, through the prefix sums of `garnirComp`. -/
theorem index_garnirSorted_eq_iff_sum {X Y : Fin (n + 1)} (hXY : X ≤ Y) :
    (garnirSorted h hg).index X = (garnirSorted h hg).index Y ↔
      ∀ k, ¬ ((X : ℕ) < ((garnirComp μ i j).take k).sum
        ∧ ((garnirComp μ i j).take k).sum ≤ Y) := by
  rw [index_eq_iff_forall _ hXY]
  constructor
  · intro H k hk
    obtain ⟨k', hk'⟩ := (exists_sum_take_filter_iff (garnirComp μ i j) _).2 ⟨k, rfl⟩
    have e : (garnirSorted h hg).sizeUpTo k' = ((garnirComp μ i j).take k).sum := hk'
    exact H k' (by rw [e]; exact hk)
  · intro H k hk
    obtain ⟨k', hk'⟩ := (exists_sum_take_filter_iff (garnirComp μ i j)
      ((garnirSorted h hg).sizeUpTo k)).1 ⟨k, rfl⟩
    exact H k' (by rw [hk']; exact hk)

/-- **`γ'` and the Garnir composition put the same positions in the same block.** -/
theorem index_garnirSorted_eq_iff (X Y : Fin (n + 1)) :
    (garnirSorted h hg).index X = (garnirSorted h hg).index Y ↔
      (garnirComposition h i j).index X = (garnirComposition h i j).index Y := by
  wlog hXY : X ≤ Y generalizing X Y
  · rw [eq_comm, this Y X (le_of_not_ge hXY), eq_comm]
  rw [index_garnirSorted_eq_iff_sum h hg hXY, index_garnirComposition_eq_iff h hg,
    rowOf_eq_iff h hXY]
  have hj : j < μ.rowLen (i + 1) := YoungDiagram.mem_iff_lt_rowLen.1 hg
  have hanti : μ.rowLen (i + 1) ≤ μ.rowLen i := μ.rowLen_anti i (i + 1) (by omega)
  have p1 := rowPrefix_succ μ i
  have p2 : rowPrefix μ (i + 2) = rowPrefix μ (i + 1) + μ.rowLen (i + 1) :=
    rowPrefix_succ μ (i + 1)
  have hXY' : (X : ℕ) ≤ Y := hXY
  have b1 := sum_take_garnirComp_belt₁ hg
  have b2 := sum_take_garnirComp_belt₂ hg
  have lowB : ∀ k ≤ i, rowPrefix μ k ≤ rowPrefix μ i := fun k hk => rowPrefix_mono μ hk
  have highB : ∀ k, i + 2 ≤ k → rowPrefix μ (i + 2) ≤ rowPrefix μ k :=
    fun k hk => rowPrefix_mono μ hk
  constructor
  · intro H
    have H1 := H (i + 1)
    have H2 := H (i + 2)
    rw [b1] at H1
    rw [b2] at H2
    -- the row prefixes away from the belt are partial sums
    have Hrow : ∀ k, k ≠ i + 1 → ¬ ((X : ℕ) < rowPrefix μ k ∧ rowPrefix μ k ≤ Y) := by
      intro k hk
      rcases Nat.lt_or_ge k (i + 1) with hk' | hk'
      · have := H k
        rwa [sum_take_garnirComp_le hg (by omega)] at this
      · have := H (i + 3 + (k - (i + 2)))
        rwa [sum_take_garnirComp_ge hg, show i + 2 + (k - (i + 2)) = k by omega] at this
    by_cases hX : rowPrefix μ i + j ≤ (X : ℕ) ∧ (X : ℕ) < rowPrefix μ i + j + (μ.rowLen i + 1)
    · left
      exact ⟨hX, by omega, by omega⟩
    · right
      refine ⟨hX, ?_, ?_⟩
      · intro hY; omega
      · intro k hk
        by_cases hk1 : k = i + 1
        · subst hk1; omega
        · exact Hrow k hk1 hk
  · rintro (⟨hX, hY⟩ | ⟨hX, hY, hrow⟩) k hk
    · rcases Nat.lt_or_ge k (i + 1) with hk' | hk'
      · rw [sum_take_garnirComp_le hg (by omega)] at hk
        have := lowB k (by omega); omega
      · rcases Nat.lt_or_ge k (i + 3) with hk'' | hk''
        · rcases (show k = i + 1 ∨ k = i + 2 by omega) with rfl | rfl
          · rw [b1] at hk; omega
          · rw [b2] at hk; omega
        · rw [show k = i + 3 + (k - (i + 3)) by omega, sum_take_garnirComp_ge hg] at hk
          have := highB (i + 2 + (k - (i + 3))) (by omega); omega
    · have hr1 := hrow (i + 1)
      rcases Nat.lt_or_ge k (i + 1) with hk' | hk'
      · rw [sum_take_garnirComp_le hg (by omega)] at hk
        exact hrow k hk
      · rcases Nat.lt_or_ge k (i + 3) with hk'' | hk''
        · rcases (show k = i + 1 ∨ k = i + 2 by omega) with rfl | rfl
          · rw [b1] at hk; omega
          · rw [b2] at hk; omega
        · rw [show k = i + 3 + (k - (i + 3)) by omega, sum_take_garnirComp_ge hg] at hk
          exact hrow _ hk

/-- **The Young subgroups agree.** -/
theorem youngOfComp_garnirSorted :
    youngOfComp (garnirSorted h hg) = youngOfComp (garnirComposition h i j) := by
  ext σ
  rw [mem_youngOfComp, mem_youngOfComp]
  exact forall_congr' fun l => index_garnirSorted_eq_iff h hg _ _

/-- **The blocks of `γ'` are a reordering of the rows of the Garnir shape.** -/
theorem rowLens_garnirShape_perm :
    (garnirShape μ i j).rowLens.Perm (garnirSorted h hg).blocks := by
  refine perm_of_countP_lt (fun x hx => (garnirShape μ i j).pos_of_mem_rowLens x hx)
    (fun x hx => (garnirSorted h hg).blocks_pos hx) fun m => ?_
  rw [← colLen_eq_countP_rowLens, garnirShape, colLen_ofComposition]
  show _ = ((garnirComp μ i j).filter _).countP _
  rw [List.countP_filter]
  congr 1
  funext x
  by_cases hx : m < x
  · have : 0 < x := by omega
    simp [hx, this]
  · simp [hx]

/-- **The Garnir match.** A composition with the Young subgroup of the Garnir composition, and
a block matching from it to the rows of the Garnir shape. -/
theorem exists_garnirMatch :
    ∃ c : Composition (n + 1), youngOfComp c = youngOfComp (garnirComposition h i j) ∧
      Nonempty (BlockMatch c (rowComp (garnirShape μ i j)
        ((QOU.BraidKnot.GarnirShapeCard.card_garnirShape hg).trans h))) :=
  ⟨garnirSorted h hg, youngOfComp_garnirSorted h hg,
    ⟨blockMatchOfPerm (by rw [rowComp_blocks]; exact rowLens_garnirShape_perm h hg)⟩⟩

end Garnir

end QOU.BraidKnot.GarnirCompositionSort
