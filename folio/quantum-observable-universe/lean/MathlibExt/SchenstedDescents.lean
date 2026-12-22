import MathlibExt.SchenstedReadbackFold
import MathlibExt.SchenstedWordRecovery

/-!
# QOU.Mathlib.SchenstedDescents — a word and its recording tableau have the same descents

Insert a letter `x` and then a letter `y`. If `y < x`, the second new cell lies in a strictly lower
row than the first (`newRowIndex_lt_of_lt`); if `x ≤ y`, it does not (`newRowIndex_le_of_le`).
In each row the letter `y` meets the row that `x` has just left, and the comparison of `x` with `y`
passes to the two letters they bump.

The recording tableau has `k` in the row where the `k`-th new cell appeared, so `k + 1` lies in a
strictly lower row than `k` exactly when the letters descend there (`rowIndices_lt_iff`), and that
row is read off the tableau by `qRowOf_eq_of_mem`.

Pure combinatorics on `ℕ`.

-- Ref: [sagan2001] §3.2–3.6; [stanley1999] Lemma 7.23.1
-/

namespace Schensted

/-- If `x ≤ y` and the second insertion bumps, so did the first, and the letters bumped are in the
same order. -/
theorem rowInsert_bump_le : ∀ (r : List ℕ), r.Sorted (· ≤ ·) → ∀ (x y y' : ℕ), x ≤ y →
    (rowInsert (rowInsert r x).1 y).2 = some y' → ∃ x', (rowInsert r x).2 = some x' ∧ x' ≤ y'
  | [], _, x, y, y', hxy, h => by
      rw [rowInsert_nil, rowInsert_cons, if_neg (by omega)] at h
      simp at h
  | a :: r, hr, x, y, y', hxy, h => by
      rw [rowInsert_cons] at h ⊢
      by_cases hx : x < a
      · rw [if_pos hx] at h ⊢
        rw [rowInsert_cons, if_neg (by omega)] at h
        exact ⟨a, rfl, (List.sorted_cons.mp hr).1 y' (rowInsert_bumped_mem h)⟩
      · rw [if_neg hx] at h ⊢
        rw [rowInsert_cons, if_neg (by omega)] at h
        exact rowInsert_bump_le r (List.sorted_cons.mp hr).2 x y y' hxy h

/-- If `y < x`, the second insertion bumps a letter, smaller than the one bumped by the first. -/
theorem rowInsert_bump_lt : ∀ (r : List ℕ) (x y : ℕ), y < x →
    ∃ y', (rowInsert (rowInsert r x).1 y).2 = some y' ∧
      ∀ x', (rowInsert r x).2 = some x' → y' < x'
  | [], x, y, hxy => ⟨x, by rw [rowInsert_nil, rowInsert_cons, if_pos hxy], by simp⟩
  | a :: r, x, y, hxy => by
      rw [rowInsert_cons]
      by_cases hx : x < a
      · rw [if_pos hx, rowInsert_cons, if_pos hxy]
        exact ⟨x, rfl, fun x' h => by simpa [← Option.some.inj h] using hx⟩
      · rw [if_neg hx, rowInsert_cons]
        by_cases hy : y < a
        · rw [if_pos hy]
          exact ⟨a, rfl, fun x' h => lt_of_le_of_lt (not_lt.mp hx) (rowInsert_bumped_gt h)⟩
        · rw [if_neg hy]
          exact rowInsert_bump_lt r x y hxy

/-- A descent of the word moves the new cell strictly down. -/
theorem newRowIndex_lt_of_lt : ∀ (T : List (List ℕ)) (x y : ℕ), y < x →
    newRowIndex T x < newRowIndex (insert T x) y
  | [], x, y, h => by
      simp only [insert, newRowIndex, rowInsert_cons, if_pos h]
      omega
  | row :: rest, x, y, h => by
      obtain ⟨y', hy', hlt⟩ := rowInsert_bump_lt row x y h
      rw [newRowIndex, insert]
      cases hb : (rowInsert row x).2 with
      | none => simp only [newRowIndex, hy']; omega
      | some x' =>
          simp only [newRowIndex, hy']
          exact Nat.succ_lt_succ (newRowIndex_lt_of_lt rest x' y' (hlt x' hb))

/-- Without a descent the new cell does not move down. -/
theorem newRowIndex_le_of_le : ∀ (T : List (List ℕ)), RowsSorted T → ∀ (x y : ℕ), x ≤ y →
    newRowIndex (insert T x) y ≤ newRowIndex T x
  | [], _, x, y, h => by
      simp [insert, newRowIndex, rowInsert_cons, if_neg (not_lt.mpr h)]
  | row :: rest, hT, x, y, h => by
      have hle := rowInsert_bump_le row (hT row List.mem_cons_self) x y
      rw [newRowIndex, insert]
      cases hb : (rowInsert row x).2 with
      | none =>
          cases hy : (rowInsert (rowInsert row x).1 y).2 with
          | none => simp [newRowIndex, hy]
          | some y' =>
              obtain ⟨x', hx', _⟩ := hle y' h hy
              rw [hb] at hx'; simp at hx'
      | some x' =>
          cases hy : (rowInsert (rowInsert row x).1 y).2 with
          | none => simp [newRowIndex, hy]
          | some y' =>
              obtain ⟨x'', hx', hle'⟩ := hle y' h hy
              rw [hb] at hx'
              obtain rfl := Option.some.inj hx'
              simp only [newRowIndex, hy]
              exact Nat.succ_le_succ (newRowIndex_le_of_le rest
                (fun r hr => hT r (List.mem_cons_of_mem _ hr)) x' y' hle')

/-- **Descents.** The row of the `(k+1)`-st new cell is strictly below that of the `k`-th exactly
when the word descends at `k`. -/
theorem rowIndices_lt_iff : ∀ (w : List ℕ) (T : List (List ℕ)), RowsSorted T →
    ∀ (k a b : ℕ), w[k]? = some a → w[k + 1]? = some b →
      ((rowIndices T w).getD k 0 < (rowIndices T w).getD (k + 1) 0 ↔ b < a)
  | [], _, _, _, _, _, h, _ => by simp at h
  | x :: w, T, hT, k + 1, a, b, ha, hb => by
      rw [rowIndices_cons, List.getD_cons_succ, List.getD_cons_succ]
      exact rowIndices_lt_iff w (insert T x) (insert_rowsSorted hT x) k a b (by simpa using ha)
        (by simpa using hb)
  | x :: [], _, _, 0, _, _, _, hb => by simp at hb
  | x :: y :: w, T, hT, 0, a, b, ha, hb => by
      obtain rfl : x = a := by simpa using ha
      obtain rfl : y = b := by simpa using hb
      rw [rowIndices_cons, rowIndices_cons]
      simp only [List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · intro h
        by_contra hge
        exact absurd (newRowIndex_le_of_le T hT x y (not_lt.mp hge)) (not_le.mpr h)
      · exact newRowIndex_lt_of_lt T x y

/-- In a tableau without repeated entries, `qRowOf` finds the row of an entry. -/
theorem qRowOf_eq_of_mem : ∀ (Q : List (List ℕ)) (i t : ℕ), (content Q).Nodup →
    t ∈ Q.getD i [] → qRowOf Q t = some i
  | [], i, t, _, h => by simp at h
  | r :: Q, 0, t, _, h => by
      rw [qRowOf_cons, if_pos (by simpa using h)]
  | r :: Q, i + 1, t, hQ, h => by
      rw [content_cons, Multiset.nodup_add] at hQ
      rw [List.getD_cons_succ] at h
      have hc : ∀ (Q : List (List ℕ)) (i : ℕ), t ∈ Q.getD i [] → t ∈ content Q := by
        intro Q
        induction Q with
        | nil => intro i h; simp at h
        | cons r Q ih =>
            intro i h
            rw [content_cons, Multiset.mem_add]
            cases i with
            | zero => exact Or.inl (by simpa using h)
            | succ i => exact Or.inr (ih i (by simpa using h))
      have hr : t ∉ r := fun ht =>
        Multiset.disjoint_left.mp hQ.2.2 (Multiset.mem_coe.mpr ht) (hc Q i h)
      rw [qRowOf_cons, if_neg hr, qRowOf_eq_of_mem Q i t hQ.2.1 h]
      rfl

end Schensted
