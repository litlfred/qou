import MathlibExt.SchenstedInsertion

/-!
# The first row of the insertion tableau is at least as long as any increasing subsequence

The easy half of Schensted's theorem, used in step 3c of the any-ring faithfulness proof for the
`𝔰𝔩₃` tower (bean `qou-phir`, PR #14505).

The first row of `insertWord w` is built by row insertion alone (`headD_insert`). Row
insertion only lowers entries (`rowInsert_getElem_le`), and if the first `p` entries are below
`x` then afterwards there is a `p`-th entry and it is at most `x` (`rowInsert_getElem_le_of_lt`).
So, letter by letter, the first row keeps the invariant: for every strictly increasing
subsequence `l` seen so far, the row has at least `|l|` entries and its `|l|`-th entry is at most
the last letter of `l` (`firstRow_inv`).

* **`length_le_firstRow`**: a strictly increasing sublist of `w` is no longer than the first
  row of `P(w)`.
-/

set_option autoImplicit false

namespace Schensted

/-- The first row of a tableau. -/
def firstRow (t : List (List ℕ)) : List ℕ := t.headD []

theorem firstRow_insert (t : List (List ℕ)) (x : ℕ) :
    firstRow (insert t x) = (rowInsert (firstRow t) x).1 := by
  cases t with
  | nil => rfl
  | cons row rest =>
      simp only [insert, firstRow, List.headD_cons]
      split <;> rfl

theorem firstRow_insertWord_concat (w : List ℕ) (x : ℕ) :
    firstRow (insertWord (w ++ [x])) = (rowInsert (firstRow (insertWord w)) x).1 := by
  simp [insertWord, List.foldl_append, firstRow_insert]

theorem firstRow_sorted (w : List ℕ) : (firstRow (insertWord w)).Pairwise (· ≤ ·) := by
  induction w using List.reverseRecOn with
  | nil => simp [insertWord, firstRow]
  | append_singleton w x ih =>
      rw [firstRow_insertWord_concat]
      exact rowInsert_sorted ih x

/-- Row insertion only lowers entries, and keeps every old position. -/
theorem rowInsert_getElem_le (r : List ℕ) (x p : ℕ) (hp : p < r.length) :
    ∃ h : p < (rowInsert r x).1.length, (rowInsert r x).1[p] ≤ r[p] := by
  induction r generalizing p with
  | nil => simp at hp
  | cons a r ih =>
      rw [rowInsert_cons]
      by_cases hx : x < a
      · simp only [if_pos hx]
        cases p with
        | zero => exact ⟨by simp, by simpa using hx.le⟩
        | succ p => exact ⟨by simpa using hp, by simp⟩
      · simp only [if_neg hx]
        cases p with
        | zero => exact ⟨by simp, by simp⟩
        | succ p =>
            obtain ⟨h, h'⟩ := ih p (by simpa using hp)
            exact ⟨by simpa using h, by simpa using h'⟩

/-- If the first `p` entries are below `x`, then after inserting `x` there is a `p`-th entry and
it is at most `x`. -/
theorem rowInsert_getElem_le_of_lt (r : List ℕ) (x p : ℕ) (hp : p ≤ r.length)
    (hlt : ∀ i (hi : i < p), r[i]'(by omega) < x) :
    ∃ h : p < (rowInsert r x).1.length, (rowInsert r x).1[p] ≤ x := by
  induction r generalizing p with
  | nil =>
      simp only [List.length_nil, Nat.le_zero] at hp
      subst hp
      exact ⟨by simp, by simp⟩
  | cons a r ih =>
      rw [rowInsert_cons]
      by_cases hx : x < a
      · simp only [if_pos hx]
        cases p with
        | zero => exact ⟨by simp, by simp⟩
        | succ p =>
            have := hlt 0 (by omega)
            simp only [List.getElem_cons_zero] at this
            omega
      · simp only [if_neg hx]
        cases p with
        | zero => exact ⟨by simp, by simpa using not_lt.1 hx⟩
        | succ p =>
            obtain ⟨h, h'⟩ := ih p (by simpa using hp)
              (fun i hi => by simpa using hlt (i + 1) (by omega))
            exact ⟨by simpa using h, by simpa using h'⟩

theorem getD_eq_getElem' (r : List ℕ) (i : ℕ) (h : i < r.length) : r.getD i 0 = r[i] := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem h, Option.getD_some]

/-- The first-row invariant of a row `r` against the letters `w` read so far. -/
def RowInv (w r : List ℕ) : Prop :=
  ∀ l : List ℕ, List.Sublist l w → l.Pairwise (· < ·) → (hl : l ≠ []) →
    l.length ≤ r.length ∧ r.getD (l.length - 1) 0 ≤ l.getLast hl

theorem rowInv_nil : RowInv [] [] := by
  intro l hl _ hne
  exact absurd (List.sublist_nil.1 hl) hne

/-- One letter of the invariant. -/
theorem rowInv_concat (w r : List ℕ) (x : ℕ) (ih : RowInv w r) (hsort : r.Pairwise (· ≤ ·)) :
    RowInv (w ++ [x]) (rowInsert r x).1 := by
  intro l hl hs hne
  have hpos : 0 < l.length := List.length_pos_iff.2 hne
  rw [List.sublist_append_iff] at hl
  obtain ⟨l₁, l₂, rfl, h₁, h₂⟩ := hl
  rcases List.sublist_singleton.1 h₂ with rfl | rfl
  · -- the subsequence does not use the new letter
    simp only [List.append_nil] at hs hne hpos ⊢
    obtain ⟨hlen, hle⟩ := ih l₁ h₁ hs hne
    obtain ⟨h', h''⟩ := rowInsert_getElem_le r x (l₁.length - 1) (by omega)
    rw [getD_eq_getElem' _ _ (by omega)] at hle
    refine ⟨?_, ?_⟩
    · rcases rowInsert_length r x with e | e <;> omega
    · rw [getD_eq_getElem' _ _ h']
      exact h''.trans hle
  · -- the subsequence ends with the new letter
    simp only [List.getLast_append_singleton, List.length_append, List.length_singleton,
      Nat.add_sub_cancel]
    by_cases h0 : l₁ = []
    · subst h0
      obtain ⟨h', h''⟩ := rowInsert_getElem_le_of_lt r x 0 (Nat.zero_le _)
        (fun i hi => absurd hi (Nat.not_lt_zero _))
      refine ⟨by simpa [Nat.one_le_iff_ne_zero, Nat.pos_iff_ne_zero] using h', ?_⟩
      rw [List.length_nil, getD_eq_getElem' _ _ h']
      exact h''
    · obtain ⟨hlen, hle⟩ := ih l₁ h₁ (hs.sublist (List.sublist_append_left _ _)) h0
      have hlast : l₁.getLast h0 < x :=
        (List.pairwise_append.1 hs).2.2 _ (List.getLast_mem h0) x (by simp)
      have hp1 : 0 < l₁.length := List.length_pos_iff.2 h0
      rw [getD_eq_getElem' _ _ (by omega)] at hle
      obtain ⟨h', h''⟩ := rowInsert_getElem_le_of_lt r x l₁.length hlen
        (fun i hi => by
          have hmono : r[i]'(by omega) ≤ r[l₁.length - 1]'(by omega) :=
            hsort.rel_get_of_le (a := ⟨i, by omega⟩) (b := ⟨l₁.length - 1, by omega⟩)
              (by simp only [Fin.mk_le_mk]; omega)
          exact lt_of_le_of_lt (hmono.trans hle) hlast)
      refine ⟨by omega, ?_⟩
      rw [getD_eq_getElem' _ _ h']
      exact h''

/-- **The first-row invariant** holds for every word. -/
theorem firstRow_inv (w : List ℕ) : RowInv w (firstRow (insertWord w)) := by
  induction w using List.reverseRecOn with
  | nil => exact rowInv_nil
  | append_singleton w x ih =>
      rw [firstRow_insertWord_concat]
      exact rowInv_concat w _ x ih (firstRow_sorted w)

/-- **The easy half of Schensted's theorem**: a strictly increasing subsequence of `w` is no
longer than the first row of the insertion tableau `P(w)`. -/
theorem length_le_firstRow (w l : List ℕ) (hl : List.Sublist l w) (hs : l.Pairwise (· < ·)) :
    l.length ≤ (firstRow (insertWord w)).length := by
  by_cases h : l = []
  · subst h; exact Nat.zero_le _
  · exact (firstRow_inv w l hl hs h).1

end Schensted
