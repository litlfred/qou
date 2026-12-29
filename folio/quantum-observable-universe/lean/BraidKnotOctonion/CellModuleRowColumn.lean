import BraidKnotOctonion.MurphyCellularSandwich
import HeckeTemperleyLieb.RowWordsHecke
import HeckeTemperleyLieb.DominoPatternCount

/-!
# The cell modules of one row and of one column

Over a commutative ring with a unit `q`, every generator `σ_i` of `H_{n+1}(q)` acts on the cell
module of the one-row partition `(n+1)` as `q` (`σ_smul_row`) and on the cell module of the
one-column partition `(1^{n+1})` as `−1` (`σ_smul_col`).

* Row: the generator `x_λ` is the sum of all `T_w`, and `σ_i x_λ = q x_λ`.
* Column: `1 + σ_0` is Murphy's element of the partition `(2, 1^{n−1})`, which is larger than
  `(1^{n+1})`, so it lies in the ideal `H^{>λ}` that is divided out. The `1 + σ_i` are conjugate to
  each other by units, by the braid relation.

-- Ref: [mathas1999] Mathas (1999), §3.2
-/

namespace QOU.BraidKnot.CellModuleRowColumn

open Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.Hecke.IwahoriHecke
open QOU.BraidKnot.CompositionYoung
open QOU.BraidKnot.CompositionMurphy (xComp σ_mul_xComp)
open QOU.BraidKnot.HeckeCellularYoungBridge
open QOU.BraidKnot.MurphySpanning (idealAbove idealAbove_mul_mem)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphySandwich
open QOU.BraidKnot.PartitionLexWellFounded (PartOf)
open QOU.Mathlib (partitionShape)

variable {n : ℕ} (K : Type*) [CommRing K] (q : K)

/-! ### Scalars on a cyclic module -/

/-- If every generator acts on `x_λ` by the scalar `c` modulo `H^{>λ}`, it acts on the whole cell
module by `c`. -/
theorem σ_smul_of_generator (p : Nat.Partition (n + 1)) (c : K)
    (h : ∀ i, σ K q n i * xl K q p - c • xl K q p ∈ idealAbove K q (shape p))
    (i : Fin n) (v : cellModule K q p) : σ K q n i • v = c • v := by
  have hall : ∀ a : QOU.Hecke.IwahoriHecke K q n,
      ∃ k : K, a * xl K q p - k • xl K q p ∈ idealAbove K q (shape p) := by
    intro a
    induction a using QOU.BraidKnot.RowWords.hecke_induction with
    | h1 => exact ⟨1, by rw [one_mul, one_smul, sub_self]; exact zero_mem _⟩
    | hσ i => exact ⟨c, h i⟩
    | hmul a b ha hb =>
      obtain ⟨k, hk⟩ := ha
      obtain ⟨l, hl⟩ := hb
      refine ⟨l * k, ?_⟩
      have e : a * b * xl K q p - (l * k) • xl K q p
          = a * (b * xl K q p - l • xl K q p) * 1 + l • (a * xl K q p - k • xl K q p) := by
        rw [mul_one, mul_sub, mul_smul_comm, smul_sub, smul_smul, mul_assoc, sub_add_sub_cancel]
      rw [e]
      exact add_mem (idealAbove_mul_mem K q _ a 1 hl) (Submodule.smul_mem _ _ hk)
    | hadd a b ha hb =>
      obtain ⟨k, hk⟩ := ha
      obtain ⟨l, hl⟩ := hb
      refine ⟨k + l, ?_⟩
      rw [add_mul, add_smul, add_sub_add_comm]
      exact add_mem hk hl
    | hsmul k a ha =>
      obtain ⟨l, hl⟩ := ha
      refine ⟨k * l, ?_⟩
      rw [smul_mul_assoc, mul_smul, ← smul_sub]
      exact Submodule.smul_mem _ _ hl
  obtain ⟨a, ha⟩ := exists_mul_xl K q p v
  obtain ⟨k, hk⟩ := hall a
  apply Subtype.ext
  rw [Submodule.coe_smul, Submodule.coe_smul_of_tower, ha, ← Submodule.Quotient.mk_smul,
    ← Submodule.Quotient.mk_smul, Submodule.Quotient.eq]
  show σ K q n i * (a * xl K q p) - c • (a * xl K q p) ∈ idealAbove K q (shape p)
  have e : σ K q n i * (a * xl K q p) - c • (a * xl K q p)
      = σ K q n i * (a * xl K q p - k • xl K q p) * 1
        + k • (σ K q n i * xl K q p - c • xl K q p) - c • (a * xl K q p - k • xl K q p) := by
    simp only [mul_one, mul_sub, mul_smul_comm, smul_sub, smul_smul]
    rw [mul_comm c k]
    abel
  rw [e]
  exact sub_mem (add_mem (idealAbove_mul_mem K q _ _ 1 hk) (Submodule.smul_mem _ _ (h i)))
    (Submodule.smul_mem _ _ hk)

/-! ### One row -/

/-- The partition with one part. -/
def rowPart (n : ℕ) : Nat.Partition (n + 1) where
  parts := {n + 1}
  parts_pos := by simp
  parts_sum := by simp

theorem rowLen_rowPart (i : ℕ) :
    (partitionShape (rowPart n)).rowLen i = if i = 0 then n + 1 else 0 := by
  rw [QOU.Mathlib.DominoPattern.rowLen_partitionShape]
  have e : (rowPart n).parts.sort (· ≥ ·) = [n + 1] := Multiset.sort_singleton _ _
  rw [e]
  cases i <;> simp [QOU.Mathlib.DominoPattern.rows]

theorem length_rowPart : (rowComp (shape (rowPart n)).1 (shape (rowPart n)).2).length = 1 := by
  rw [rowComp_length]
  refine le_antisymm (not_lt.1 fun h => ?_) (Nat.pos_of_ne_zero fun h => ?_)
  · have h1 := YoungDiagram.mem_iff_lt_rowLen.1 (YoungDiagram.mem_iff_lt_colLen.2 h)
    rw [rowLen_rowPart] at h1
    simp at h1
  · have h1 : (0, 0) ∈ partitionShape (rowPart n) :=
      YoungDiagram.mem_iff_lt_rowLen.2 (by rw [rowLen_rowPart]; simp)
    exact absurd h (Nat.pos_iff_ne_zero.1 (YoungDiagram.mem_iff_lt_colLen.1 h1))

/-- Any two labels lie in the one row. -/
theorem index_rowPart (x y : Fin (n + 1)) :
    (rowComp (shape (rowPart n)).1 (shape (rowPart n)).2).index x
      = (rowComp (shape (rowPart n)).1 (shape (rowPart n)).2).index y := by
  have hb := length_rowPart (n := n)
  have h1 := ((rowComp (shape (rowPart n)).1 (shape (rowPart n)).2).index x).2
  have h2 := ((rowComp (shape (rowPart n)).1 (shape (rowPart n)).2).index y).2
  exact Fin.ext (by omega)

/-- **On the cell module of one row every `σ_i` is `q`.** -/
theorem σ_smul_row (i : Fin n) (v : cellModule K q (rowPart n)) : σ K q n i • v = q • v := by
  refine σ_smul_of_generator K q _ q (fun j => ?_) i v
  rw [σ_mul_xComp K q _ j (index_rowPart _ _), sub_self]
  exact zero_mem _

/-! ### One column -/

/-- The partition with all parts equal to one. -/
def colPart (n : ℕ) : Nat.Partition (n + 1) where
  parts := Multiset.replicate (n + 1) 1
  parts_pos := fun h => by rw [Multiset.eq_of_mem_replicate h]; exact one_pos
  parts_sum := by simp [add_comm]

theorem rowLen_colPart_zero : (partitionShape (colPart n)).rowLen 0 = 1 := by
  rw [QOU.Mathlib.DominoPattern.rowLen_partitionShape, QOU.Mathlib.DominoPattern.rows]
  have hlen : 0 < ((colPart n).parts.sort (· ≥ ·)).length := by
    rw [Multiset.length_sort]; simp [colPart]
  have hm := List.getElem_mem hlen
  rw [List.getD_eq_getElem _ _ hlen]
  exact Multiset.eq_of_mem_replicate ((Multiset.mem_sort _).1 hm)

/-- The row lengths `2, 1, …, 1` of a diagram with `m + 2` cells. -/
def hookRows (m : ℕ) : List ℕ := 2 :: List.replicate m 1

theorem hookRows_sorted (m : ℕ) : (hookRows m).Pairwise (· ≥ ·) := by
  refine List.pairwise_cons.2 ⟨fun b hb => ?_, List.pairwise_replicate.2 (Or.inr le_rfl)⟩
  rw [List.eq_of_mem_replicate hb]; exact one_le_two

/-- The diagram with row lengths `2, 1, …, 1`. -/
def hookShape (m : ℕ) : PartOf (m + 2) :=
  ⟨YoungDiagram.ofRowLens (hookRows m) (List.sortedGE_iff_pairwise.2 (hookRows_sorted m)), by
    rw [QOU.Mathlib.card_cells_ofRowLens]; simp [hookRows, add_comm]⟩

theorem rowLens_hookShape (m : ℕ) : (hookShape m).1.rowLens = hookRows m :=
  YoungDiagram.rowLens_ofRowLens_eq_self (hw := List.sortedGE_iff_pairwise.2 (hookRows_sorted m)) fun x hx => by
    rcases List.mem_cons.1 hx with rfl | h
    · exact two_pos
    · rw [List.eq_of_mem_replicate h]; exact one_pos

theorem sizeUpTo_hookShape (m k : ℕ) (hk : k ≤ m) :
    (rowComp (hookShape m).1 (hookShape m).2).sizeUpTo (k + 1) = k + 2 := by
  rw [Composition.sizeUpTo, rowComp_blocks, rowLens_hookShape, hookRows, List.take_succ_cons,
    List.sum_cons, List.take_replicate, List.sum_replicate, min_eq_left hk, smul_eq_mul, mul_one,
    add_comm]

/-- Two labels in one row of `(2, 1, …, 1)` are equal, or both are among the first two. -/
theorem eq_or_lt_two (m : ℕ) (x y : Fin (m + 2))
    (h : (rowComp (hookShape m).1 (hookShape m).2).index x
      = (rowComp (hookShape m).1 (hookShape m).2).index y) :
    x = y ∨ ((x : ℕ) < 2 ∧ (y : ℕ) < 2) := by
  set c := rowComp (hookShape m).1 (hookShape m).2 with hc
  have hlen : c.length = m + 1 := by
    rw [hc, Composition.length, rowComp_blocks, rowLens_hookShape, hookRows, List.length_cons,
      List.length_replicate]
  have h1 := c.sizeUpTo_index_le x
  have h2 := c.lt_sizeUpTo_index_succ x
  have h3 := c.sizeUpTo_index_le y
  have h4 := c.lt_sizeUpTo_index_succ y
  rw [← h] at h3 h4
  rw [Fin.val_succ] at h2 h4
  have hk := (c.index x).2
  generalize ((c.index x : Fin c.length) : ℕ) = k at h1 h2 h3 h4 hk
  rw [hlen] at hk
  rw [sizeUpTo_hookShape m k (by omega)] at h2 h4
  rcases k with _ | k
  · exact Or.inr ⟨h2, h4⟩
  · rw [sizeUpTo_hookShape m k (by omega)] at h1 h3
    exact Or.inl (Fin.ext (by omega))

/-- The Young subgroup of `(2, 1, …, 1)` is `{1, s_0}`. -/
theorem mem_young_hookShape (m : ℕ) (w : Perm (Fin (m + 2))) :
    w ∈ youngOfComp (rowComp (hookShape m).1 (hookShape m).2)
      ↔ w = 1 ∨ w = Equiv.swap 0 1 := by
  set c := rowComp (hookShape m).1 (hookShape m).2 with hc
  have h01 : c.index 0 = c.index 1 := by
    have hs := sizeUpTo_hookShape m 0 (Nat.zero_le _)
    have key : ∀ x : Fin (m + 2), (x : ℕ) < 2 → (c.index x : ℕ) = 0 := by
      intro x hx
      by_contra hne
      have h1 := c.sizeUpTo_index_le x
      have h2 := c.monotone_sizeUpTo (show 0 + 1 ≤ (c.index x : ℕ) by omega)
      rw [hs] at h2
      omega
    exact Fin.ext ((key 0 (by simp)).trans (key 1 (by simp)).symm)
  rw [mem_youngOfComp]
  constructor
  · intro h'
    have h : ∀ x, c.index (w x) = c.index x := fun x => by
      have := h' (w x)
      rw [Equiv.symm_apply_apply] at this
      exact this.symm
    have hfix : ∀ x : Fin (m + 2), 2 ≤ (x : ℕ) → w x = x := fun x hx =>
      (eq_or_lt_two m _ _ (h x)).resolve_right fun h' => by omega
    have hlt : ∀ x : Fin (m + 2), (x : ℕ) < 2 → w x = 0 ∨ w x = 1 := by
      intro x hx
      by_contra hne
      push_neg at hne
      have h2 : 2 ≤ (w x : ℕ) := by
        by_contra h3
        rcases Nat.lt_succ_iff_lt_or_eq.1 (not_le.1 h3) with h4 | h4
        · exact hne.1 (Fin.ext (by simpa using h4))
        · exact hne.2 (Fin.ext (by simpa using h4))
      have h3 := w.injective (hfix (w x) h2)
      rw [h3] at h2
      omega
    have h0 := hlt 0 (by simp)
    have h1 := hlt 1 (by simp)
    have hne : (0 : Fin (m + 2)) ≠ 1 := by simp
    have hrest : ∀ x : Fin (m + 2), x ≠ 0 → x ≠ 1 → w x = x := fun x a b => hfix x (by
      have ha : (x : ℕ) ≠ 0 := fun e => a (Fin.ext (by simpa using e))
      have hb : (x : ℕ) ≠ 1 := fun e => b (Fin.ext (by simpa using e))
      omega)
    rcases h0 with h0 | h0
    · left
      have h1' : w 1 = 1 := h1.resolve_left fun e => hne (w.injective (h0.trans e.symm))
      ext1 x
      by_cases a : x = 0
      · rw [a, h0, Perm.one_apply]
      · by_cases b : x = 1
        · rw [b, h1', Perm.one_apply]
        · rw [hrest x a b, Perm.one_apply]
    · right
      have h1' : w 1 = 0 := h1.resolve_right fun e => hne (w.injective (h0.trans e.symm))
      ext1 x
      by_cases a : x = 0
      · rw [a, h0, Equiv.swap_apply_left]
      · by_cases b : x = 1
        · rw [b, h1', Equiv.swap_apply_right]
        · rw [hrest x a b, Equiv.swap_apply_of_ne_of_ne a b]
  · rintro (rfl | rfl) x
    · rfl
    · rw [Equiv.symm_swap]
      by_cases a : x = 0
      · rw [a, Equiv.swap_apply_left, h01]
      · by_cases b : x = 1
        · rw [b, Equiv.swap_apply_right, h01]
        · rw [Equiv.swap_apply_of_ne_of_ne a b]

/-- Murphy's element of `(2, 1, …, 1)` is `1 + σ_0`. -/
theorem xComp_hookShape (m : ℕ) :
    xComp K q (rowComp (hookShape m).1 (hookShape m).2) = 1 + σ K q (m + 1) 0 := by
  have hs : ({w | w ∈ youngOfComp (rowComp (hookShape m).1 (hookShape m).2)}
      : Finset (Perm (Fin (m + 2)))) = {1, Equiv.swap 0 1} := by
    ext w
    rw [Finset.mem_filter, mem_young_hookShape]
    simp
  have hne : (1 : Perm (Fin (m + 2))) ≠ Equiv.swap 0 1 := fun e => by
    have h := congrArg (fun w : Perm (Fin (m + 2)) => w 0) e
    simp at h
  rw [xComp, QOU.BraidKnot.HeckeMurphy.murphySum, hs, Finset.sum_pair hne, Tw_one]
  congr 1
  have h := σ_mul_Tw_of_lt K q (m + 1) 0 1 (by simp)
  rw [Tw_one, mul_one, one_mul] at h
  exact h.symm

/-- `1 + σ_i` lies in the ideal divided out in the cell module of one column. -/
theorem one_add_σ_mem [Invertible q] : ∀ (i : ℕ) (hi : i < n),
    1 + σ K q n ⟨i, hi⟩ ∈ idealAbove K q (shape (colPart n))
  | 0, hi => by
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.1 hi)
    refine Submodule.subset_span ⟨hookShape m, ⟨0, fun s hs => absurd hs (Nat.not_lt_zero s), ?_⟩,
      1, 1, ?_⟩
    · show (partitionShape (colPart (m + 1))).rowLen 0 < (hookShape m).1.rowLen 0
      rw [rowLen_colPart_zero]
      have h : (0, 1) ∈ (hookShape m).1 := by
        rw [hookShape, YoungDiagram.mem_ofRowLens]
        exact ⟨by simp [hookRows], by simp [hookRows]⟩
      exact YoungDiagram.mem_iff_lt_rowLen.1 h
    · rw [one_mul, mul_one, xComp_hookShape]; rfl
  | i + 1, hi => by
    have ih := one_add_σ_mem i (by omega)
    set a := σ K q n ⟨i, by omega⟩ with ha
    set b := σ K q n ⟨i + 1, hi⟩ with hb
    have hbr : a * b * a = b * a * b := σ_braid K q n ⟨i, by omega⟩ hi
    set a' := σInv K q n ⟨i, by omega⟩ with ha'
    set b' := σInv K q n ⟨i + 1, hi⟩ with hb'
    have h1 : a * a' = 1 := σ_mul_σInv K q n _
    have h2 : b * b' = 1 := σ_mul_σInv K q n _
    have e : 1 + b = a * b * (1 + a) * (b' * a') := by
      have e1 : a * b * (1 + a) = (1 + b) * (a * b) := by
        rw [mul_add, mul_one, hbr, add_mul, one_mul, mul_assoc]
      rw [e1, mul_assoc, mul_assoc a b, ← mul_assoc b b', h2, one_mul, h1, mul_one]
    rw [e]
    exact idealAbove_mul_mem K q _ _ _ ih

/-- **On the cell module of one column every `σ_i` is `−1`.** -/
theorem σ_smul_col [Invertible q] (i : Fin n) (v : cellModule K q (colPart n)) :
    σ K q n i • v = (-1 : K) • v := by
  refine σ_smul_of_generator K q _ (-1) (fun j => ?_) i v
  have h := idealAbove_mul_mem K q (shape (colPart n)) 1 (xl K q (colPart n))
    (one_add_σ_mem K q j.1 j.2)
  have e : 1 * (1 + σ K q n ⟨j.1, j.2⟩) * xl K q (colPart n)
      = σ K q n j * xl K q (colPart n) - (-1 : K) • xl K q (colPart n) := by
    rw [one_mul, add_mul, one_mul, neg_one_smul, sub_neg_eq_add, add_comm]
  rwa [e] at h

end QOU.BraidKnot.CellModuleRowColumn
