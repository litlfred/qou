import MathlibExt.SchenstedInsertion

/-!
# QOU.Mathlib.SchenstedRestrict — insertion commutes with restricting to small values

Stage 2, step 1 of bean `qou-anpu` (RSK symmetry on involutions). Fomin's growth-diagram proof of
`P(w⁻¹) = Q(w)` reads the shapes of `P` restricted to the values below each threshold `j`. This
file proves the fact that makes those shapes computable: **cutting a Schensted tableau down to its
entries `< j` gives the tableau of the subword of letters `< j`.**

`rowAt T k` is row `k` of `T`, read as `[]` past the bottom, so two tableaux that differ only by
empty rows at the bottom have the same rows. Rows of the restriction are `(rowAt T k).filter (· < j)`.

* Inserting a large letter (`j ≤ x`) leaves the small entries where they were
  (`insert_restrict_ge`): it only ever bumps entries larger than itself.
* Inserting a small letter (`x < j`) commutes with the cut (`insert_restrict_lt`). In each row the
  restricted row is a prefix of the full one. If `x` bumps a small entry, the same happens in the
  prefix; if it bumps a large one, the prefix simply grows by `x` at its end, and the large entry's
  cascade below touches only large entries.
* Folding along a word gives **`insertWord_restrict`**: `P(w)` cut at `j` is `P(w|_{<j})`, row by row.

| | |
|---|---|
| `rowInsert_filter_ge` | a letter `≥ j` leaves a row's small entries unchanged |
| `rowInsert_filter_lt` | a letter `< j` commutes with cutting a sorted row |
| `insert_rowAt_congr` | insertion ignores empty rows at the bottom |
| `insert_restrict_ge` / `insert_restrict_lt` | the two cases on a tableau |
| `insertWord_restrict` | **`P(w)` cut at `j` is `P(w|_{<j})`** |

## Base ring (§7c)

Pure combinatorics on `ℕ`; nothing archimedean, nothing fitted.

## References

- [fomin1995] S. Fomin, Schensted algorithms for dual graded graphs, J. Algebraic Combin. 4 (1995).
- [stanley1999] Enumerative Combinatorics 2, §7.13 (RSK symmetry) and §7.13 notes.
-/

namespace Schensted

/-- Row `k` of a tableau, read as the empty row past the bottom. -/
def rowAt (T : List (List ℕ)) (k : ℕ) : List ℕ := T.getD k []

@[simp] theorem rowAt_nil (k : ℕ) : rowAt [] k = [] := by simp [rowAt]
@[simp] theorem rowAt_cons_zero (r : List ℕ) (T : List (List ℕ)) : rowAt (r :: T) 0 = r := rfl
@[simp] theorem rowAt_cons_succ (r : List ℕ) (T : List (List ℕ)) (k : ℕ) :
    rowAt (r :: T) (k + 1) = rowAt T k := rfl

theorem rowAt_map (f : List ℕ → List ℕ) (hf : f [] = []) (T : List (List ℕ)) (k : ℕ) :
    rowAt (T.map f) k = f (rowAt T k) := by
  induction T generalizing k with
  | nil => simp [hf]
  | cons r T ih => cases k with
    | zero => rfl
    | succ k => exact ih k

/-! ## One row -/

/-- A letter `x ≥ j` leaves the entries `< j` of a row as they were. -/
theorem rowInsert_filter_ge {j x : ℕ} (hx : j ≤ x) : ∀ (r : List ℕ),
    (rowInsert r x).1.filter (· < j) = r.filter (· < j)
  | [] => by simp [rowInsert, not_lt.mpr hx]
  | a :: r => by
      rw [rowInsert_cons]
      by_cases hxa : x < a
      · rw [if_pos hxa]
        simp [not_lt.mpr hx, not_lt.mpr (le_trans hx (le_of_lt hxa))]
      · rw [if_neg hxa]
        simp only [List.filter_cons]
        rw [rowInsert_filter_ge hx r]

/-- In a weakly increasing row, the entries past the first one `≥ j` are all `≥ j`. -/
theorem filter_lt_eq_nil_of_sorted {j a : ℕ} {r : List ℕ} (hs : (a :: r).Pairwise (· ≤ ·))
    (ha : j ≤ a) : r.filter (· < j) = [] := by
  rw [List.pairwise_cons] at hs
  rw [List.filter_eq_nil_iff]
  intro b hb
  simpa using le_trans ha (hs.1 b hb)

/-- **A small letter commutes with the cut.** For `x < j` and a weakly increasing row `r`, the cut
of the new row is the new row of the cut, and the cut row bumps what the full row bumps when that
is small, and nothing otherwise. -/
theorem rowInsert_filter_lt {j x : ℕ} (hx : x < j) : ∀ (r : List ℕ), r.Pairwise (· ≤ ·) →
    (rowInsert r x).1.filter (· < j) = (rowInsert (r.filter (· < j)) x).1 ∧
    ((rowInsert r x).2 = none → (rowInsert (r.filter (· < j)) x).2 = none) ∧
    (∀ y, (rowInsert r x).2 = some y → y < j → (rowInsert (r.filter (· < j)) x).2 = some y) ∧
    (∀ y, (rowInsert r x).2 = some y → j ≤ y → (rowInsert (r.filter (· < j)) x).2 = none)
  | [], _ => by simp [rowInsert, hx]
  | a :: r, hs => by
      by_cases hxa : x < a
      · by_cases haj : a < j
        · have hf : (a :: r).filter (· < j) = a :: r.filter (· < j) := by simp [haj]
          rw [hf, rowInsert_cons, rowInsert_cons, if_pos hxa, if_pos hxa]
          refine ⟨by simp [hx], fun h => by simp at h, fun y hy _ => hy, fun y hy hyj => ?_⟩
          simp only [Option.some.injEq] at hy
          exact absurd (hy ▸ haj) (not_lt.mpr hyj)
        · have hnil := filter_lt_eq_nil_of_sorted hs (not_lt.mp haj)
          have hf : (a :: r).filter (· < j) = [] := by simp [haj, hnil]
          rw [hf, rowInsert_cons, if_pos hxa]
          refine ⟨by simp [hx, hnil], fun h => by simp at h, fun y hy hyj => ?_, fun _ _ _ => rfl⟩
          simp only [Option.some.injEq] at hy
          exact absurd (hy ▸ hyj) haj
      · have haj : a < j := lt_of_le_of_lt (not_lt.mp hxa) hx
        have hf : (a :: r).filter (· < j) = a :: r.filter (· < j) := by simp [haj]
        have ih := rowInsert_filter_lt hx r (List.pairwise_cons.mp hs).2
        rw [hf, rowInsert_cons, rowInsert_cons, if_neg hxa, if_neg hxa]
        refine ⟨?_, ih.2.1, ih.2.2.1, ih.2.2.2⟩
        simp only [List.filter_cons, haj, decide_true, if_true]
        rw [ih.1]

/-! ## The cascade -/

/-- **Insertion ignores empty rows at the bottom.** Tableaux with the same rows (reading `[]` past
the bottom) stay so after inserting the same letter. -/
theorem insert_rowAt_congr : ∀ (A B : List (List ℕ)), (∀ k, rowAt A k = rowAt B k) →
    ∀ (x k : ℕ), rowAt (insert A x) k = rowAt (insert B x) k
  | [], [], _, _, _ => rfl
  | [], b :: B, h, x, k => by
      have hb : b = [] := by simpa using (h 0).symm
      have hB : ∀ k, rowAt B k = [] := fun k => by simpa using (h (k + 1)).symm
      subst hb
      cases k with
      | zero => simp [insert, rowInsert]
      | succ k => simp [insert, rowInsert, hB k]
  | a :: A, [], h, x, k => by
      have ha : a = [] := by simpa using h 0
      have hA : ∀ k, rowAt A k = [] := fun k => by simpa using h (k + 1)
      subst ha
      cases k with
      | zero => simp [insert, rowInsert]
      | succ k => simp [insert, rowInsert, hA k]
  | a :: A, b :: B, h, x, k => by
      have hab : a = b := h 0
      have hAB : ∀ k, rowAt A k = rowAt B k := fun k => h (k + 1)
      subst hab
      cases hb : (rowInsert a x).2 with
      | none =>
          simp only [insert, hb]
          cases k with
          | zero => rfl
          | succ k => exact hAB k
      | some y =>
          simp only [insert, hb]
          cases k with
          | zero => rfl
          | succ k => exact insert_rowAt_congr A B hAB y k

/-- **A large letter leaves the small entries in place.** -/
theorem insert_restrict_ge {j : ℕ} : ∀ (T : List (List ℕ)) {x : ℕ}, j ≤ x → ∀ k,
    (rowAt (insert T x) k).filter (· < j) = (rowAt T k).filter (· < j)
  | [], x, hx, k => by
      cases k with
      | zero => simp [insert, not_lt.mpr hx]
      | succ k => simp [insert]
  | row :: rest, x, hx, k => by
      cases hb : (rowInsert row x).2 with
      | none =>
          simp only [insert, hb]
          cases k with
          | zero => exact rowInsert_filter_ge hx row
          | succ k => rfl
      | some y =>
          simp only [insert, hb]
          cases k with
          | zero => exact rowInsert_filter_ge hx row
          | succ k =>
              exact insert_restrict_ge rest (le_trans hx (le_of_lt (rowInsert_bumped_gt hb))) k

/-- **A small letter commutes with the cut.** -/
theorem insert_restrict_lt {j : ℕ} : ∀ (T : List (List ℕ)), RowsSorted T → ∀ {x : ℕ}, x < j →
    ∀ k, (rowAt (insert T x) k).filter (· < j) =
      rowAt (insert (T.map (List.filter (· < j))) x) k
  | [], _, x, hx, k => by
      cases k with
      | zero => simp [insert, hx]
      | succ k => simp [insert]
  | row :: rest, hT, x, hx, k => by
      have hrow : row.Pairwise (· ≤ ·) := hT row (List.mem_cons_self ..)
      have hrest : RowsSorted rest := fun r hr => hT r (List.mem_cons_of_mem _ hr)
      have hR := rowInsert_filter_lt hx row hrow
      have hmap : ∀ k, rowAt (rest.map (List.filter (· < j))) k = (rowAt rest k).filter (· < j) :=
        fun k => rowAt_map _ (by simp) rest k
      rw [List.map_cons]
      cases hb : (rowInsert row x).2 with
      | none =>
          have hb' := hR.2.1 hb
          simp only [insert, hb, hb']
          cases k with
          | zero => exact hR.1
          | succ k => exact (hmap k).symm
      | some y =>
          by_cases hyj : y < j
          · have hb' := hR.2.2.1 y hb hyj
            simp only [insert, hb, hb']
            cases k with
            | zero => exact hR.1
            | succ k => exact insert_restrict_lt rest hrest hyj k
          · have hb' := hR.2.2.2 y hb (not_lt.mp hyj)
            simp only [insert, hb, hb']
            cases k with
            | zero => exact hR.1
            | succ k =>
                simp only [rowAt_cons_succ]
                rw [insert_restrict_ge rest (not_lt.mp hyj) k, hmap k]

/-- **Folding the cut along a word.** If `T` cut at `j` has the rows of `T'`, then after inserting
`v` into `T` and `v|_{<j}` into `T'` this still holds. -/
theorem foldl_insert_restrict {j : ℕ} : ∀ (v : List ℕ) (T T' : List (List ℕ)), RowsSorted T →
    (∀ k, (rowAt T k).filter (· < j) = rowAt T' k) →
    ∀ k, (rowAt (v.foldl insert T) k).filter (· < j) =
      rowAt ((v.filter (· < j)).foldl insert T') k
  | [], _, _, _, h, k => h k
  | x :: v, T, T', hT, h, k => by
      by_cases hx : x < j
      · have hf : (x :: v).filter (· < j) = x :: v.filter (· < j) := by simp [hx]
        rw [hf, List.foldl_cons, List.foldl_cons]
        refine foldl_insert_restrict v (insert T x) (insert T' x) (insert_rowsSorted hT x)
          (fun k => ?_) k
        rw [insert_restrict_lt T hT hx k]
        refine insert_rowAt_congr _ _ (fun k => ?_) x k
        rw [rowAt_map _ (by simp)]
        exact h k
      · have hf : (x :: v).filter (· < j) = v.filter (· < j) := by simp [hx]
        rw [hf, List.foldl_cons]
        refine foldl_insert_restrict v (insert T x) T' (insert_rowsSorted hT x)
          (fun k => ?_) k
        rw [insert_restrict_ge T (not_lt.mp hx) k]
        exact h k

/-- **`P(w)` cut at `j` is `P(w|_{<j})`**, row by row. -/
theorem insertWord_restrict (j : ℕ) (w : List ℕ) (k : ℕ) :
    (rowAt (insertWord w) k).filter (· < j) = rowAt (insertWord (w.filter (· < j))) k :=
  foldl_insert_restrict w [] [] rowsSorted_nil (fun k => by simp) k

end Schensted
