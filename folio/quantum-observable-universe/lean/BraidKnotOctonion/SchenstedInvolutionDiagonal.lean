import BraidKnotOctonion.SchenstedRSKEquiv
import HeckeTemperleyLieb.SYTBranchingBijection
import MathlibExt.SchenstedSymmetry

/-!
# QOU.Mathlib.SchenstedInvolutionDiagonal — an involution's two RSK tableaux coincide

Stage 3, step 1 of bean `qou-anpu`. `MathlibExt.SchenstedSymmetry` proves `P(w) = Q(w)` row by row
for an involution written as a word over `{0, …, n−1}`. The corpus's RSK correspondence `rskPair`
works with `σ : Equiv.Perm (Fin n)`, shifts letters to `{1, …, n}` and packages both tableaux as
`StandardYoungTableau`s. This file carries the symmetry across that packaging:

**`rskPair_diag`**: if `σ * σ = 1` then the insertion and recording tableaux of `rskPair σ` are the
same standard Young tableau.

The steps:

* Schensted insertion commutes with adding one to every letter (`insertWord_map_succ`), and the
  recording tableau does not see the shift (`insertWordRec_snd_map_succ`).
* An involution's word is its own inverse word (`invWord_permWord_of_involution`).
* A tableau with sorted rows and distinct entries is fixed by which row holds each entry
  (`insertWord_eq_recording_of_involution`, through `List.eq_of_perm_of_sorted`).

## Base ring (§7c)

Pure combinatorics on `ℕ`; nothing archimedean, nothing fitted.

## References

- [stanley1999] Enumerative Combinatorics 2, Thm. 7.13.1 and Cor. 7.13.2.
-/

namespace Schensted
open _root_.QOU.Mathlib

/-! ## Adding one to every letter -/

theorem rowInsert_map_succ : ∀ (r : List ℕ) (x : ℕ),
    rowInsert (r.map (· + 1)) (x + 1) = ((rowInsert r x).1.map (· + 1), (rowInsert r x).2.map (· + 1))
  | [], x => by simp [rowInsert]
  | a :: r, x => by
      simp only [List.map_cons, rowInsert_cons]
      by_cases h : x < a
      · have h' : x + 1 < a + 1 := by omega
        simp [h, h']
      · have h' : ¬ x + 1 < a + 1 := by omega
        simp [h, h', rowInsert_map_succ r x]

theorem insert_shiftT : ∀ (T : List (List ℕ)) (x : ℕ),
    insert (shiftT T) (x + 1) = shiftT (insert T x)
  | [], x => rfl
  | row :: T, x => by
      have hr := rowInsert_map_succ row x
      cases hb : (rowInsert row x).2 with
      | none =>
          rw [shiftT_cons]
          simp only [insert, hr, hb, Option.map_none]
          rfl
      | some y =>
          rw [shiftT_cons]
          simp only [insert, hr, hb, Option.map_some]
          rw [insert_shiftT T y]
          rfl

theorem newRowIndex_shiftT : ∀ (T : List (List ℕ)) (x : ℕ),
    newRowIndex (shiftT T) (x + 1) = newRowIndex T x
  | [], x => rfl
  | row :: T, x => by
      have hr := rowInsert_map_succ row x
      cases hb : (rowInsert row x).2 with
      | none =>
          rw [shiftT_cons]
          simp only [newRowIndex, hr, hb, Option.map_none]
      | some y =>
          rw [shiftT_cons]
          simp only [newRowIndex, hr, hb, Option.map_some]
          rw [newRowIndex_shiftT T y]

theorem foldl_insert_map_succ : ∀ (w : List ℕ) (T : List (List ℕ)),
    (w.map (· + 1)).foldl insert (shiftT T) = shiftT (w.foldl insert T)
  | [], _ => rfl
  | x :: w, T => by
      simp only [List.map_cons, List.foldl_cons]
      rw [insert_shiftT, foldl_insert_map_succ w (insert T x)]

/-- **Insertion commutes with the shift `v ↦ v + 1`.** -/
theorem insertWord_map_succ (w : List ℕ) : insertWord (w.map (· + 1)) = shiftT (insertWord w) :=
  foldl_insert_map_succ w []

theorem rowIndices_map_succ : ∀ (w : List ℕ) (T : List (List ℕ)),
    rowIndices (shiftT T) (w.map (· + 1)) = rowIndices T w
  | [], _ => rfl
  | x :: w, T => by
      simp only [List.map_cons, rowIndices_cons]
      rw [newRowIndex_shiftT, insert_shiftT, rowIndices_map_succ w (insert T x)]

/-- **The recording tableau does not see the shift.** -/
theorem insertWordRec_snd_map_succ (w : List ℕ) :
    (insertWordRec (w.map (· + 1))).2 = (insertWordRec w).2 := by
  rw [insertWordRec_snd_eq_qAppendSteps, insertWordRec_snd_eq_qAppendSteps]
  have := rowIndices_map_succ w []
  rw [show shiftT ([] : List (List ℕ)) = [] from rfl] at this
  rw [this]

/-! ## Reading a tableau off its rows -/

theorem qRowOf_eq_some_iff : ∀ (Q : List (List ℕ)), (content Q).Nodup → ∀ (v k : ℕ),
    qRowOf Q v = some k ↔ v ∈ rowAt Q k
  | [], _, v, k => by simp
  | r :: Q, h, v, k => by
      rw [content_cons, Multiset.nodup_add] at h
      have ih := qRowOf_eq_some_iff Q h.2.1 v
      rw [qRowOf_cons]
      by_cases hv : v ∈ r
      · rw [if_pos hv]
        cases k with
        | zero => simp [hv]
        | succ k =>
            simp only [Option.some.injEq, Nat.zero_ne_add_one, false_iff, rowAt_cons_succ]
            intro hmem
            exact Multiset.disjoint_left.mp h.2.2 (by simpa using hv)
              (mem_content_of_mem_rowAt Q k hmem)
      · rw [if_neg hv]
        cases k with
        | zero =>
            simp only [rowAt_cons_zero, hv, iff_false]
            intro hc
            cases hq : qRowOf Q v <;> simp [hq] at hc
        | succ k =>
            rw [rowAt_cons_succ, ← ih k]
            cases hq : qRowOf Q v <;> simp

theorem eq_of_rowAt_eq {T T' : List (List ℕ)} (hl : T.length = T'.length)
    (h : ∀ k, rowAt T k = rowAt T' k) : T = T' := by
  refine List.ext_getElem hl (fun i h1 h2 => ?_)
  have := h i
  simp only [rowAt] at this
  rwa [getD_row_eq h1, getD_row_eq h2] at this

/-! ## An involution's word -/

/-- The word `σ(0), …, σ(n−1)` of a permutation, unshifted. -/
def permWord {n : ℕ} (σ : Equiv.Perm (Fin n)) : List ℕ :=
  (List.finRange n).map (fun i => (σ i : ℕ))

theorem wordOfPerm_eq_map {n : ℕ} (σ : Equiv.Perm (Fin n)) :
    wordOfPerm σ = (permWord σ).map (· + 1) := by
  simp [wordOfPerm, permWord, List.map_map, Function.comp_def]

theorem length_permWord {n : ℕ} (σ : Equiv.Perm (Fin n)) : (permWord σ).length = n := by
  simp [permWord]

theorem getElem_permWord {n : ℕ} (σ : Equiv.Perm (Fin n)) {i : ℕ} (hi : i < (permWord σ).length) :
    (permWord σ)[i] = (σ ⟨i, by simpa [length_permWord] using hi⟩ : ℕ) := by
  simp [permWord]

theorem permWord_perm {n : ℕ} (σ : Equiv.Perm (Fin n)) : (permWord σ).Perm (List.range n) := by
  refine (List.perm_ext_iff_of_nodup ?_ List.nodup_range).mpr (fun a => ?_)
  · exact (List.nodup_finRange n).map (fun x y h => σ.injective (Fin.val_injective h))
  · simp only [permWord, List.mem_map, List.mem_finRange, List.mem_range, true_and]
    constructor
    · rintro ⟨i, rfl⟩; exact (σ i).isLt
    · intro ha; exact ⟨σ.symm ⟨a, ha⟩, by simp⟩

/-- **An involution is its own inverse word.** -/
theorem invWord_permWord_of_involution {n : ℕ} {σ : Equiv.Perm (Fin n)} (hσ : σ * σ = 1) :
    invWord n (permWord σ) = permWord σ := by
  have hw := permWord_perm σ
  refine List.ext_getElem (by rw [length_invWord, length_permWord]) (fun v h1 h2 => ?_)
  have hv : v < n := by simpa [length_permWord] using h2
  set i : ℕ := (σ ⟨v, hv⟩ : ℕ) with hi
  have hin : i < (permWord σ).length := by rw [length_permWord]; exact (σ ⟨v, hv⟩).isLt
  have hσσ : σ (σ ⟨v, hv⟩) = ⟨v, hv⟩ := by
    have := congrArg (fun τ : Equiv.Perm (Fin n) => τ ⟨v, hv⟩) hσ
    simpa [Equiv.Perm.mul_apply] using this
  have hwi : (permWord σ)[i] = v := by
    rw [getElem_permWord]
    have : (⟨i, by simpa [length_permWord] using hin⟩ : Fin n) = σ ⟨v, hv⟩ := Fin.ext rfl
    rw [this, hσσ]
  rw [(getElem_eq_iff_invWord hw hin h1).mp hwi, getElem_permWord]

/-- **`P = Q` for an involution, as list tableaux.** -/
theorem insertWord_eq_recording_of_involution {n : ℕ} {σ : Equiv.Perm (Fin n)}
    (hσ : σ * σ = 1) : insertWord (permWord σ) = (insertWordRec (permWord σ)).2 := by
  have hw := permWord_perm σ
  have hlen : (permWord σ).length = n := length_permWord σ
  have hndw : (permWord σ).Nodup := hw.nodup_iff.mpr List.nodup_range
  have hcP : (content (insertWord (permWord σ))).Nodup := by
    rw [insertWord_content, Multiset.coe_nodup]; exact hndw
  have hcQ : (content (insertWordRec (permWord σ)).2).Nodup := by
    rw [insertWordRec_snd_content, Multiset.coe_nodup]; exact List.nodup_range
  have hshape := insertWordRec_shape_eq_P (permWord σ)
  refine eq_of_rowAt_eq ?_ (fun k => ?_)
  · have := congrArg List.length hshape
    simpa [tableauShape] using this.symm
  · have hsP := rowsSorted_rowAt _ (insertWord_rowsSorted (permWord σ)) k
    have hsQ := rowsSorted_rowAt _ (insertWordRec_snd_rowsSorted (permWord σ)) k
    refine List.Perm.eq_of_pairwise (fun _ _ _ _ h₁ h₂ => antisymm h₁ h₂) hsP hsQ ?_
    refine (List.perm_ext_iff_of_nodup (nodup_rowAt _ hcP k) (nodup_rowAt _ hcQ k)).mpr
      (fun v => ?_)
    by_cases hv : v < n
    · rw [mem_rowAt_insertWord_iff_of_involution hw (invWord_permWord_of_involution hσ) hv k,
        qRowOf_eq_some_iff _ hcQ]
    · constructor
      · intro hm
        have := mem_content_of_mem_rowAt _ k hm
        rw [insertWord_content, Multiset.mem_coe] at this
        exact absurd (List.mem_range.mp (hw.mem_iff.mp this)) hv
      · intro hm
        have := mem_content_of_mem_rowAt _ k hm
        rw [insertWordRec_snd_content, Multiset.mem_coe, List.mem_range] at this
        omega

/-- **An involution's insertion and recording tableaux are the same standard Young tableau.** -/
theorem rskPair_diag {n : ℕ} {σ : Equiv.Perm (Fin n)} (hσ : σ * σ = 1) :
    (rskPair σ).2.1 = (rskPair σ).2.2 := by
  have hL : insertWord (wordOfPerm σ) = shiftT (insertWordRec (wordOfPerm σ)).2 := by
    rw [wordOfPerm_eq_map, insertWord_map_succ, insertWordRec_snd_map_succ,
      insertWord_eq_recording_of_involution hσ]
  refine syt_ext (fun i j => ?_)
  have h2 : (rskPair σ).2.2.entry i j =
      ((shiftT (insertWordRec (wordOfPerm σ)).2).getD i []).getD j 0 := by
    simp only [rskPair, rskPairWord, entry_cast]; rfl
  rw [h2, ← hL]
  rfl

end Schensted
