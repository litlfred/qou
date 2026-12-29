import MathlibExt.SchenstedReadbackFold
import MathlibExt.SchenstedRSKInjective

/-!
# QOU.Mathlib.SchenstedDescent — RSK preserves descents (row bumping lemma)

Stage 1 of bean `qou-anpu`. The q-analogue of `∑_{λ ⊢ n} f^λ = I(n)` that
`prop:binding-period-involution-statistic` cites (Stanley, *EC2* Lemma 7.23.1) rests on one fact
about Schensted insertion: **a word has a descent at `k` exactly when the recording tableau puts
`k + 1` in a strictly lower row than `k`.** This file proves it for the list model of RSK in
`SchenstedInsertion`, for every word over `ℕ` (repeated letters allowed).

The proof is the row bumping lemma (Fulton, *Young Tableaux* §1.1), in the half that concerns rows.
Insert `x` and then `x'` into a tableau with weakly increasing rows.

* If `x ≤ x'`, the second new cell is **weakly above** the first (`newRowIndex_insert_le`). In
  each row `x'` lands to the right of `x`, so whatever it bumps is at least what `x` bumped; when
  `x` stopped in a row, `x'` stops there too, or higher.
* If `x' < x`, the second new cell is **strictly below** the first (`newRowIndex_lt_insert`). In
  each row `x'` bumps something no larger than `x`, which is smaller than what `x` bumped, so the
  second cascade never stops before the first; it always goes at least one row further.

The two cases are exhaustive and exclusive, which gives the equivalence `newRowIndex_lt_iff`.
Reading it along a word gives `rowIndices_lt_iff`, and `qRowOf_qAppendSteps_zero` (the recording
tableau stores the row indices) turns it into the statement about `Q(w)`: **`qRow_lt_iff`**.

| | |
|---|---|
| `rowInsert_snd_none_of_le` | a row all `≤ x'` takes `x'` without a bump |
| `rowInsert_pair_le` | `x ≤ x'`: the second bump is no smaller than the first, or absent |
| `rowInsert_pair_lt` | `x' < x`: the second insertion always bumps, and bumps a value `≤ x` |
| `newRowIndex_insert_le` | `x ≤ x'`: the second new cell is weakly above the first |
| `newRowIndex_lt_insert` | `x' < x`: the second new cell is strictly below the first |
| `newRowIndex_lt_iff` | the two together |
| `rowIndices_lt_iff` | along a word: row `k + 1` is lower than row `k` iff `w[k+1] < w[k]` |
| `qRow_lt_iff` | **the descent sets of `w` and of `Q(w)` coincide** |

## Base ring (§7c)

Pure combinatorics on `ℕ`; nothing archimedean, no fractions, nothing fitted.

## References

- [stanley1999] Enumerative Combinatorics 2, Lemma 7.23.1.
- [fulton1997] Young Tableaux, §1.1 (row bumping lemma).
-/

namespace Schensted

/-! ## One row -/

/-- A row whose entries are all `≤ x'` takes `x'` at its end, with no bump. -/
theorem rowInsert_snd_none_of_le : ∀ (r : List ℕ) (x' : ℕ), (∀ a ∈ r, a ≤ x') →
    (rowInsert r x').2 = none
  | [], _, _ => rfl
  | a :: r, x', h => by
      rw [rowInsert_cons, if_neg (not_lt.mpr (h a (List.mem_cons_self ..)))]
      exact rowInsert_snd_none_of_le r x' (fun b hb => h b (List.mem_cons_of_mem _ hb))

/-- **Row bumping, weak case.** Insert `x`, then `x' ≥ x`, into a weakly increasing row. If the
first insertion did not bump, neither does the second; if it bumped `y`, the second bumps nothing
or a value `≥ y`. -/
theorem rowInsert_pair_le : ∀ (r : List ℕ), r.Pairwise (· ≤ ·) → ∀ {x x' : ℕ}, x ≤ x' →
    ((rowInsert r x).2 = none → (rowInsert (rowInsert r x).1 x').2 = none) ∧
    (∀ y y', (rowInsert r x).2 = some y → (rowInsert (rowInsert r x).1 x').2 = some y' → y ≤ y')
  | [], _, x, x', h => by
      refine ⟨fun _ => ?_, fun y y' hy _ => by simp [rowInsert] at hy⟩
      simp only [rowInsert_nil]
      rw [rowInsert_cons, if_neg (not_lt.mpr h)]
      rfl
  | a :: r, hs, x, x', h => by
      rw [List.pairwise_cons] at hs
      by_cases hxa : x < a
      · rw [rowInsert_cons, if_pos hxa]
        refine ⟨fun h0 => by simp at h0, fun y y' hy hy' => ?_⟩
        simp only [Option.some.injEq] at hy
        subst hy
        simp only [rowInsert_cons, if_neg (not_lt.mpr h)] at hy'
        exact hs.1 y' (rowInsert_bumped_mem hy')
      · have ih := rowInsert_pair_le r hs.2 h
        have hx'a : ¬ x' < a := fun h' => hxa (lt_of_le_of_lt h h')
        rw [rowInsert_cons, if_neg hxa]
        simp only [rowInsert_cons, if_neg hx'a]
        exact ih

/-- **Row bumping, strict case.** Insert `x`, then `x' < x`. The second insertion always bumps,
and what it bumps is at most `x`: it is `x` itself or an entry left of where `x` went. -/
theorem rowInsert_pair_lt : ∀ (r : List ℕ) {x x' : ℕ}, x' < x →
    ∃ y', (rowInsert (rowInsert r x).1 x').2 = some y' ∧ y' ≤ x
  | [], x, x', h => ⟨x, by simp [rowInsert, h], le_rfl⟩
  | a :: r, x, x', h => by
      by_cases hxa : x < a
      · refine ⟨x, ?_, le_rfl⟩
        rw [rowInsert_cons, if_pos hxa]
        simp [rowInsert_cons, h]
      · rw [rowInsert_cons, if_neg hxa]
        by_cases hx'a : x' < a
        · exact ⟨a, by simp [rowInsert_cons, hx'a], not_lt.mp hxa⟩
        · simp only [rowInsert_cons, if_neg hx'a]
          exact rowInsert_pair_lt r h

/-! ## The cascade -/

/-- **The second new cell is weakly above the first** when `x ≤ x'`. -/
theorem newRowIndex_insert_le : ∀ (T : List (List ℕ)), RowsSorted T → ∀ {x x' : ℕ}, x ≤ x' →
    newRowIndex (insert T x) x' ≤ newRowIndex T x
  | [], _, x, x', h => by
      have := (rowInsert_pair_le [] List.Pairwise.nil h).1 rfl
      simp only [insert, newRowIndex]
      simp only [rowInsert_nil] at this
      rw [this]
  | row :: rest, hT, x, x', h => by
      have hrow : row.Pairwise (· ≤ ·) := hT row (List.mem_cons_self ..)
      have hrest : RowsSorted rest := fun r hr => hT r (List.mem_cons_of_mem _ hr)
      have hp := rowInsert_pair_le row hrow h
      cases hb : (rowInsert row x).2 with
      | none =>
          have h2 := hp.1 hb
          simp only [insert, newRowIndex, hb, h2, le_refl]
      | some y =>
          simp only [insert, newRowIndex, hb]
          cases hb' : (rowInsert (rowInsert row x).1 x').2 with
          | none => exact Nat.zero_le _
          | some y' =>
              simp only
              exact Nat.succ_le_succ
                (newRowIndex_insert_le rest hrest (hp.2 y y' hb hb'))

/-- **The second new cell is strictly below the first** when `x' < x`. -/
theorem newRowIndex_lt_insert : ∀ (T : List (List ℕ)) {x x' : ℕ}, x' < x →
    newRowIndex T x < newRowIndex (insert T x) x'
  | [], x, x', h => by
      obtain ⟨y', hy', -⟩ := rowInsert_pair_lt [] h
      simp only [rowInsert_nil] at hy'
      simp only [insert, newRowIndex, hy']
      exact Nat.succ_pos _
  | row :: rest, x, x', h => by
      obtain ⟨y', hy', hy'x⟩ := rowInsert_pair_lt row h
      cases hb : (rowInsert row x).2 with
      | none =>
          simp only [insert, newRowIndex, hb, hy']
          exact Nat.succ_pos _
      | some y =>
          have hy'y : y' < y := lt_of_le_of_lt hy'x (rowInsert_bumped_gt hb)
          simp only [insert, newRowIndex, hb, hy']
          exact Nat.succ_lt_succ (newRowIndex_lt_insert rest hy'y)

/-- **Descent at one step.** In a tableau with weakly increasing rows, inserting `x` then `x'`
puts the second new cell strictly below the first exactly when `x' < x`. -/
theorem newRowIndex_lt_iff (T : List (List ℕ)) (hT : RowsSorted T) (x x' : ℕ) :
    newRowIndex T x < newRowIndex (insert T x) x' ↔ x' < x := by
  refine ⟨fun hlt => ?_, newRowIndex_lt_insert T⟩
  by_contra hle
  exact absurd (newRowIndex_insert_le T hT (not_lt.mp hle)) (not_le.mpr hlt)

/-! ## Along a word -/

/-- **Descents along a word.** For every `k` with `k + 1 < |w|`, the `(k+1)`-st letter's new cell
lies strictly below the `k`-th's exactly when `w` descends at `k`. -/
theorem rowIndices_lt_iff : ∀ (T : List (List ℕ)), RowsSorted T → ∀ (w : List ℕ) (k : ℕ),
    k + 1 < w.length →
    ((rowIndices T w).getD k 0 < (rowIndices T w).getD (k + 1) 0 ↔ w.getD (k + 1) 0 < w.getD k 0)
  | _, _, [], _, hk => absurd hk (by simp)
  | _, _, [_], _, hk => absurd hk (by simp)
  | T, hT, x :: x' :: rest, 0, _ => by
      simp only [rowIndices_cons, List.getD_cons_zero, List.getD_cons_succ]
      exact newRowIndex_lt_iff T hT x x'
  | T, hT, x :: x' :: rest, k + 1, hk => by
      have hk' : k + 1 < (x' :: rest).length := by simpa using hk
      have ih := rowIndices_lt_iff (insert T x) (insert_rowsSorted hT x) (x' :: rest) k hk'
      rw [rowIndices_cons]
      simpa only [List.getD_cons_succ] using ih

/-- **RSK preserves descents** (Stanley, *EC2* Lemma 7.23.1). Let `Q = Q(w)` be the recording
tableau. For `k + 1 < |w|`, the timestamps `k` and `k + 1` sit in rows `a` and `b` of `Q`, and
`a < b` exactly when `w` descends at `k`. So the descent set of `w` is the descent set of `Q(w)`,
and `maj w = maj Q(w)`. -/
theorem qRow_lt_iff (w : List ℕ) (k : ℕ) (hk : k + 1 < w.length) :
    ∃ a b, qRowOf (insertWordRec w).2 k = some a ∧ qRowOf (insertWordRec w).2 (k + 1) = some b ∧
      (a < b ↔ w.getD (k + 1) 0 < w.getD k 0) := by
  have hlen := rowIndices_length [] w
  refine ⟨(rowIndices [] w).getD k 0, (rowIndices [] w).getD (k + 1) 0, ?_, ?_, ?_⟩
  · rw [insertWordRec_snd_eq_qAppendSteps]
    exact qRowOf_qAppendSteps_zero _ k (by omega)
  · rw [insertWordRec_snd_eq_qAppendSteps]
    exact qRowOf_qAppendSteps_zero _ (k + 1) (by omega)
  · exact rowIndices_lt_iff [] rowsSorted_nil w k hk

end Schensted
