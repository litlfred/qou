import BraidKnotOctonion.SchenstedFirstRow
import BraidKnotOctonion.MurphyFirstRowIdeal
import BraidKnotOctonion.PermColourCoset

/-!
# A sorted permutation for every Murphy index with first row at most three

Step 3c of the any-ring faithfulness proof for the `𝔰𝔩₃` tower (bean `qou-phir`, PR #14505).

For a Murphy index `x` whose shape has first row `ν₁ ≤ 3`, let `π` be its Robinson–Schensted
permutation and `w = π ∘ rev`.

* `length_le_three_of_lowIdx`: a strictly increasing subsequence of `π` has length at most `3`
  (the easy half of Schensted's theorem, `Schensted.length_le_firstRow`).
* `decLen`: the length of the longest decreasing subsequence of `w` ending at a position, by
  well-founded recursion. It strictly increases along every descent (`decLen_lt`) and is
  realised by a chain (`exists_decChain`), so for `w` it is at most `3`.
* **`isSorted_lowColour`**: `w` is sorted for the 3-colouring `(decLen w − 1) ∘ w⁻¹`, so by
  `PermColourCoset.length_lt_of_isSorted` it is the strictly shortest element of its colour
  coset (Mirsky's colouring).
* `lowPerm_injective`: different indices give different permutations.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.Sl3RSKFamily

open Equiv
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex murphyIndexEquivPerm murphyIndexEquivRSKCodomain)
open QOU.BraidKnot.MurphyFirstRowIdeal (lowIdx shapeOf)
open QOU.BraidKnot.PermColourCoset (IsSorted)

/-! ### Decreasing chains -/

section Dec

variable {N : ℕ} (w : Perm (Fin N))

/-- The length of the longest decreasing subsequence of `w` ending at position `j`. -/
def decLen (j : Fin N) : ℕ :=
  1 + ((Finset.univ.filter fun i : Fin N => i < j ∧ w j < w i).attach.sup
    fun i => decLen i.1)
termination_by (j : ℕ)
decreasing_by exact (Finset.mem_filter.1 i.2).2.1

theorem decLen_eq (j : Fin N) :
    decLen w j = 1 + ((Finset.univ.filter fun i : Fin N => i < j ∧ w j < w i).attach.sup
      fun i => decLen w i.1) := by
  rw [decLen]

/-- `decLen` strictly increases along a descent. -/
theorem decLen_lt {i j : Fin N} (hij : i < j) (hw : w j < w i) : decLen w i < decLen w j := by
  rw [decLen_eq w j]
  have hmem : i ∈ Finset.univ.filter fun i : Fin N => i < j ∧ w j < w i := by
    simp [hij, hw]
  have := Finset.le_sup (f := fun i : {x // x ∈ Finset.univ.filter
    fun i : Fin N => i < j ∧ w j < w i} => decLen w i.1) (Finset.mem_attach _ ⟨i, hmem⟩)
  simp only at this
  omega

/-- A chain realising `decLen`, listed from its last position backwards: positions decrease and
values increase along the list. -/
theorem exists_decChain_aux (k : ℕ) (j : Fin N) (hj : (j : ℕ) = k) :
    ∃ l : List (Fin N), l.head? = some j ∧ l.Pairwise (· > ·) ∧ (l.map w).Pairwise (· < ·) ∧
      l.length = decLen w j := by
  induction k using Nat.strong_induction_on generalizing j with
  | _ k ih =>
    set S := Finset.univ.filter fun i : Fin N => i < j ∧ w j < w i
    by_cases hS : S = ∅
    · refine ⟨[j], rfl, List.pairwise_singleton _ _, List.pairwise_singleton _ _, ?_⟩
      rw [decLen_eq w j]
      change 1 = 1 + (S.attach.sup fun i => decLen w i.1)
      simp [hS]
    · obtain ⟨⟨i, hi⟩, -, hsup⟩ := Finset.exists_mem_eq_sup S.attach
        (by rw [Finset.attach_nonempty_iff]; exact Finset.nonempty_iff_ne_empty.2 hS)
        (fun i => decLen w i.1)
      have hi' := (Finset.mem_filter.1 hi).2
      obtain ⟨l, hhead, hs, hv, hlen⟩ := ih i (hj ▸ hi'.1) i rfl
      obtain ⟨rest, rfl⟩ : ∃ rest, l = i :: rest := by
        cases l with
        | nil => simp at hhead
        | cons a rest => simp only [List.head?_cons, Option.some.injEq] at hhead; exact ⟨rest, hhead ▸ rfl⟩
      refine ⟨j :: i :: rest, rfl, ?_, ?_, ?_⟩
      · rw [List.pairwise_cons]
        refine ⟨fun b hb => ?_, hs⟩
        rcases List.mem_cons.1 hb with rfl | hb
        · exact hi'.1
        · exact lt_trans ((List.pairwise_cons.1 hs).1 b hb) hi'.1
      · rw [List.map_cons, List.pairwise_cons]
        refine ⟨fun b hb => ?_, hv⟩
        rw [List.map_cons] at hv
        rcases List.mem_cons.1 hb with rfl | hb
        · exact hi'.2
        · exact lt_trans hi'.2 ((List.pairwise_cons.1 hv).1 b hb)
      · rw [decLen_eq w j, List.length_cons, hlen]
        change decLen w i + 1 = 1 + (S.attach.sup fun i => decLen w i.1)
        rw [← hsup]
        omega

theorem exists_decChain (j : Fin N) :
    ∃ l : List (Fin N), l.head? = some j ∧ l.Pairwise (· > ·) ∧ (l.map w).Pairwise (· < ·) ∧
      l.length = decLen w j :=
  exists_decChain_aux w j j rfl

theorem one_le_decLen (j : Fin N) : 1 ≤ decLen w j := by
  rw [decLen_eq]; omega

/-- If every decreasing chain has length at most `k`, so does `decLen`. -/
theorem decLen_le {k : ℕ}
    (hk : ∀ l : List (Fin N), l.Pairwise (· > ·) → (l.map w).Pairwise (· < ·) → l.length ≤ k)
    (j : Fin N) : decLen w j ≤ k := by
  obtain ⟨l, -, hs, hv, hlen⟩ := exists_decChain w j
  exact hlen ▸ hk l hs hv

end Dec

/-! ### Increasing subsequences of a permutation and the first row -/

section Inc

variable {N : ℕ}

/-- A strictly increasing list of positions is a sublist of `finRange`. -/
theorem sublist_finRange {L : List (Fin N)} (hL : L.Pairwise (· < ·)) :
    List.Sublist L (List.finRange N) :=
  List.sublist_of_subperm_of_sorted
    (List.subperm_of_subset hL.nodup (fun a _ => List.mem_finRange a)) hL
    (List.pairwise_lt_finRange N)

/-- An increasing subsequence of `π` is no longer than the first row of `P(π)`. -/
theorem length_le_firstRow_of_perm (π : Perm (Fin N)) {L : List (Fin N)}
    (hL : L.Pairwise (· < ·)) (hv : (L.map π).Pairwise (· < ·)) :
    L.length ≤ (Schensted.firstRow (Schensted.insertWord (Schensted.wordOfPerm π))).length := by
  have hsub : List.Sublist (L.map fun i => (π i : ℕ) + 1) (Schensted.wordOfPerm π) :=
    (sublist_finRange hL).map _
  have hsort : (L.map fun i => (π i : ℕ) + 1).Pairwise (· < ·) := by
    have : (L.map fun i => (π i : ℕ) + 1) = (L.map π).map fun v : Fin N => (v : ℕ) + 1 := by
      rw [List.map_map]; rfl
    rw [this]
    exact hv.map _ (fun a b h => Nat.add_lt_add_right (Fin.lt_iff_val_lt_val.1 h) 1)
  have h := Schensted.length_le_firstRow _ _ hsub hsort
  rwa [List.length_map] at h

end Inc

end QOU.BraidKnot.Sl3RSKFamily

namespace QOU.BraidKnot.Sl3RSKFamily

open Equiv
open QOU.BraidKnot.HeckeMurphyYoung (MurphyIndex murphyIndexEquivPerm murphyIndexEquivRSKCodomain)
open QOU.BraidKnot.MurphyFirstRowIdeal (lowIdx shapeOf)

/-! ### The RSK shape of a Murphy index -/

theorem rskShape_eq {N : ℕ} (x : MurphyIndex N) :
    Schensted.pShape (Schensted.wordOfPerm (murphyIndexEquivPerm N x))
      = QOU.Mathlib.partitionShape x.1 := by
  have h : Schensted.rskEquiv N (murphyIndexEquivPerm N x)
      = (murphyIndexEquivRSKCodomain N).symm x := by
    simp [murphyIndexEquivPerm]
  have h2 := congrArg (fun X => (X.1.1 : YoungDiagram)) h
  simp only [Schensted.rskEquiv_apply] at h2
  exact h2.trans rfl

theorem headD_le_rowLen (T : List (List ℕ)) (h : (Schensted.tableauShape T).Pairwise (· ≥ ·)) :
    (T.headD []).length ≤ (YoungDiagram.ofRowLens (Schensted.tableauShape T) h).rowLen 0 := by
  cases T with
  | nil => simp
  | cons row rest =>
      have h0 : 0 < (Schensted.tableauShape (row :: rest)).length := by
        simp [Schensted.tableauShape]
      have := YoungDiagram.rowLen_ofRowLens (hw := h) ⟨0, h0⟩
      simp only at this
      rw [this]
      simp [Schensted.tableauShape]

theorem firstRow_le_rowLen (w : List ℕ) :
    (Schensted.firstRow (Schensted.insertWord w)).length ≤ (Schensted.pShape w).rowLen 0 :=
  headD_le_rowLen _ _

/-! ### The family -/

variable {m : ℕ}

/-- An increasing subsequence of the RSK permutation of an index in `lowIdx` has length at most
`3`. -/
theorem length_le_three_of_lowIdx (x : MurphyIndex (m + 3 + 1)) (hx : x ∈ lowIdx m)
    {L : List (Fin (m + 3 + 1))} (hL : L.Pairwise (· < ·))
    (hv : (L.map (murphyIndexEquivPerm _ x)).Pairwise (· < ·)) : L.length ≤ 3 := by
  have h1 := length_le_firstRow_of_perm _ hL hv
  have h2 := firstRow_le_rowLen (Schensted.wordOfPerm (murphyIndexEquivPerm _ x))
  rw [rskShape_eq] at h2
  have h3 : ¬ 4 ≤ (shapeOf x).1.rowLen 0 := hx
  change ¬ 4 ≤ (QOU.Mathlib.partitionShape x.1).rowLen 0 at h3
  omega

/-- The permutation of an index: its RSK permutation, read backwards. -/
noncomputable def lowPerm (x : MurphyIndex (m + 3 + 1)) : Perm (Fin (m + 3 + 1)) :=
  murphyIndexEquivPerm _ x * Fin.revPerm

theorem lowPerm_injective : Function.Injective (lowPerm (m := m)) := by
  intro x y h
  exact (murphyIndexEquivPerm _).injective (mul_right_cancel h)

/-- A decreasing subsequence of `lowPerm x` has length at most `3`. -/
theorem decChain_le_three (x : MurphyIndex (m + 3 + 1)) (hx : x ∈ lowIdx m)
    (l : List (Fin (m + 3 + 1))) (hs : l.Pairwise (· > ·))
    (hv : (l.map (lowPerm x)).Pairwise (· < ·)) : l.length ≤ 3 := by
  have hL : (l.map Fin.rev).Pairwise (· < ·) :=
    hs.map _ (fun a b h => Fin.rev_lt_rev.2 h)
  have hv' : ((l.map Fin.rev).map (murphyIndexEquivPerm _ x)).Pairwise (· < ·) := by
    rw [List.map_map]
    exact hv
  have := length_le_three_of_lowIdx x hx hL hv'
  rwa [List.length_map] at this

theorem decLen_le_three (x : MurphyIndex (m + 3 + 1)) (hx : x ∈ lowIdx m)
    (j : Fin (m + 3 + 1)) : decLen (lowPerm x) j ≤ 3 :=
  decLen_le _ (decChain_le_three x hx) j

/-- **Mirsky's colouring** of the positions: one less than the longest decreasing chain ending
there. -/
noncomputable def lowColour (x : MurphyIndex (m + 3 + 1)) (hx : x ∈ lowIdx m)
    (j : Fin (m + 3 + 1)) : Fin 3 :=
  ⟨decLen (lowPerm x) j - 1, by have := decLen_le_three x hx j; omega⟩

/-- The colouring of values that the family is sorted for. -/
noncomputable def lowCol (x : MurphyIndex (m + 3 + 1)) (hx : x ∈ lowIdx m) :
    Fin (m + 3 + 1) → Fin 3 :=
  fun v => lowColour x hx ((lowPerm x).symm v)

/-- **`lowPerm x` is sorted for `lowCol x`**: increasing on each Mirsky colour class. -/
theorem isSorted_lowCol (x : MurphyIndex (m + 3 + 1)) (hx : x ∈ lowIdx m) :
    QOU.BraidKnot.PermColourCoset.IsSorted (lowCol x hx) (lowPerm x) := by
  intro i j hij hc
  simp only [lowCol, Equiv.symm_apply_apply, lowColour, Fin.mk.injEq] at hc
  by_contra hlt
  have hji : lowPerm x j < lowPerm x i := lt_of_le_of_ne (not_lt.1 hlt)
    (fun e => absurd ((lowPerm x).injective e) (ne_of_lt hij).symm)
  have h := decLen_lt (lowPerm x) hij hji
  have h1 := one_le_decLen (lowPerm x) i
  omega

end QOU.BraidKnot.Sl3RSKFamily
