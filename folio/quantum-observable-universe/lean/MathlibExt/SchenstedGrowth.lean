import MathlibExt.SchenstedRestrict
import MathlibExt.SchenstedDescent

/-!
# QOU.Mathlib.SchenstedGrowth — Fomin's local rule for Schensted insertion

Stage 2, step 2 of bean `qou-anpu` (RSK symmetry on involutions). Fomin's growth diagram of a
word `w` records, for every position `i` and threshold `j`, the shape of `P(w₁ ⋯ wᵢ)` cut down to
its entries `< j`. This file proves that one square of that diagram is determined by the other
three corners and by whether the letter at that position equals the threshold: **the local rule**.

Fix a tableau `T` with weakly increasing rows and distinct entries, and a new letter `x` not in it.
Write `ρ`, `μ`, `ν`, `λ` for the cut shapes of `T` at `j`, of `insert T x` at `j`, of `T` at
`j + 1`, and of `insert T x` at `j + 1`. Then (`cutShape_insert_succ`)

    λ(k) = max(μ(k), ν(k)) + [k = 0 and x = j] + [k ≥ 1] · (min(μ(k−1), ν(k−1)) − ρ(k−1)).

The right side is `localRule ρ μ ν (x = j)`, and it is **symmetric in `μ` and `ν`**
(`localRule_comm`). That symmetry is what will turn the diagram of `w` into the transposed diagram
of `w⁻¹`, and hence give `P(w⁻¹) = Q(w)`.

The proof is the case analysis of Fomin (1995) for Schensted insertion, done on the list model.

* `x > j`: neither cut sees `x` (`insert_restrict_ge`), so `μ = ρ` and `λ = ν`.
* `x = j`: `j` is not yet in `T`, so `ν = ρ`, and `j` is the largest entry of the `j + 1` cut, so
  it lands at the end of row 0.
* `x < j` and `j ∉ T`: the two cuts agree, so `ν = ρ` and `λ = μ`.
* `x < j` and `j` in row `r` of `T`: the `j + 1` cut is the `j` cut with `j` appended to row `r`
  (`extendRow`). Inserting `x` runs the same cascade in both (`insert_extendRow`), except that a
  cascade which stops in row `r` of the small cut now bumps `j` instead, and `j` drops to the end
  of row `r + 1`.

| | |
|---|---|
| `extendRow S r j` | `S` with `j` appended to row `r` |
| `rowInsert_append_of_none` / `_of_some` | a row with a larger last entry `j` |
| `insert_eq_extendRow_zero` | inserting a new maximum appends it to row 0 |
| `insert_extendRow` | the cascade with `j` appended to row `r` |
| `length_rowAt_insert` | insertion adds one cell, in row `newRowIndex` |
| `filter_lt_succ_eq` | a sorted row's entries `≤ j` are those `< j`, then the `j`s |
| `cutShape_insert_succ` | **the local rule** |
| `localRule_comm` | it is symmetric in `μ` and `ν` |

## Base ring (§7c)

Pure combinatorics on `ℕ`; nothing archimedean, nothing fitted.

## References

- [fomin1995] S. Fomin, Schensted algorithms for dual graded graphs, J. Algebraic Combin. 4 (1995).
- [stanley1999] Enumerative Combinatorics 2, §7.13 (RSK symmetry).
-/

namespace Schensted

/-! ## Appending a new maximum to one row -/

/-- `extendRow S r j` appends `j` to row `r` of `S`, padding with empty rows if `S` is shorter. -/
def extendRow : List (List ℕ) → ℕ → ℕ → List (List ℕ)
  | [], 0, j => [[j]]
  | [], r + 1, j => [] :: extendRow [] r j
  | row :: S, 0, j => (row ++ [j]) :: S
  | row :: S, r + 1, j => row :: extendRow S r j

theorem rowAt_extendRow (j : ℕ) : ∀ (S : List (List ℕ)) (r k : ℕ),
    rowAt (extendRow S r j) k = rowAt S k ++ (if k = r then [j] else [])
  | [], 0, 0 => rfl
  | [], 0, k + 1 => by simp [extendRow]
  | [], r + 1, 0 => by simp [extendRow]
  | [], r + 1, k + 1 => by simpa [extendRow] using rowAt_extendRow j [] r k
  | _ :: _, 0, 0 => rfl
  | _ :: _, 0, k + 1 => by simp [extendRow]
  | _ :: _, r + 1, 0 => by simp [extendRow]
  | _ :: S, r + 1, k + 1 => by simpa [extendRow] using rowAt_extendRow j S r k

/-- Every entry of `S` is `< j`. -/
def AllBelow (S : List (List ℕ)) (j : ℕ) : Prop := ∀ row ∈ S, ∀ a ∈ row, a < j

theorem allBelow_cons {row : List ℕ} {S : List (List ℕ)} {j : ℕ} (h : AllBelow (row :: S) j) :
    (∀ a ∈ row, a < j) ∧ AllBelow S j :=
  ⟨h row (List.mem_cons_self ..), fun r hr => h r (List.mem_cons_of_mem _ hr)⟩

/-- A row that takes `x` without a bump, followed by a larger `j`: now `x` bumps `j`. -/
theorem rowInsert_append_of_none {j x : ℕ} (hx : x < j) : ∀ (row : List ℕ),
    (rowInsert row x).2 = none → rowInsert (row ++ [j]) x = (row ++ [x], some j)
  | [], _ => by simp [rowInsert, hx]
  | a :: row, h => by
      rw [rowInsert_cons] at h
      by_cases hxa : x < a
      · rw [if_pos hxa] at h; simp at h
      · rw [if_neg hxa] at h
        rw [List.cons_append, rowInsert_cons, if_neg hxa,
          rowInsert_append_of_none hx row h]
        rfl

/-- A row that bumps `y` keeps bumping `y` when a larger `j` is appended. -/
theorem rowInsert_append_of_some {j x y : ℕ} : ∀ (row : List ℕ),
    (rowInsert row x).2 = some y → rowInsert (row ++ [j]) x = ((rowInsert row x).1 ++ [j], some y)
  | [], h => by simp [rowInsert] at h
  | a :: row, h => by
      rw [rowInsert_cons] at h
      by_cases hxa : x < a
      · rw [if_pos hxa] at h
        rw [List.cons_append, rowInsert_cons, if_pos hxa, rowInsert_cons, if_pos hxa]
        simp only [Option.some.injEq] at h
        rw [h]; rfl
      · rw [if_neg hxa] at h
        rw [List.cons_append, rowInsert_cons, if_neg hxa, rowInsert_cons, if_neg hxa,
          rowInsert_append_of_some row h]
        simp

/-- **A new maximum goes to the end of row 0.** -/
theorem insert_eq_extendRow_zero {j : ℕ} : ∀ (S : List (List ℕ)), AllBelow S j →
    insert S j = extendRow S 0 j
  | [], _ => rfl
  | row :: S, h => by
      have hnone : (rowInsert row j).2 = none :=
        rowInsert_snd_none_of_le row j (fun a ha => le_of_lt ((allBelow_cons h).1 a ha))
      simp only [insert, hnone, extendRow]
      rw [rowInsert_eq_append_of_none row j hnone]

/-- **The cascade with `j` appended to row `r`.** Inserting `x < j` into `S` (all entries `< j`)
with `j` appended to row `r` runs the cascade of `S`, then puts `j` back: at the end of row `r`,
or — when the cascade of `S` stops in row `r`, so that `x`'s cascade bumps `j` there — at the end
of row `r + 1`. -/
theorem insert_extendRow {j x : ℕ} (hx : x < j) : ∀ (S : List (List ℕ)) (r : ℕ), AllBelow S j →
    insert (extendRow S r j) x =
      extendRow (insert S x) (if newRowIndex S x = r then r + 1 else r) j
  | [], 0, _ => by simp [extendRow, insert, rowInsert, hx, newRowIndex]
  | [], r + 1, _ => by simp [extendRow, insert, rowInsert, newRowIndex]
  | row :: S, 0, h => by
      cases hb : (rowInsert row x).2 with
      | none =>
          have hA := rowInsert_append_of_none hx row hb
          simp only [extendRow, insert, hA, hb, newRowIndex, if_true]
          rw [insert_eq_extendRow_zero S (allBelow_cons h).2, rowInsert_eq_append_of_none row x hb]
      | some y =>
          have hB := rowInsert_append_of_some (j := j) row hb
          simp only [extendRow, insert, hB, hb, newRowIndex, Nat.add_one_ne_zero, if_false]
  | row :: S, r + 1, h => by
      cases hb : (rowInsert row x).2 with
      | none =>
          simp only [extendRow, insert, hb, newRowIndex, Nat.zero_ne_add_one, if_false]
      | some y =>
          have hy : y < j := (allBelow_cons h).1 y (rowInsert_bumped_mem hb)
          have ih := insert_extendRow hy S r (allBelow_cons h).2
          simp only [extendRow, insert, hb, newRowIndex]
          rw [ih]
          by_cases hr : newRowIndex S y = r
          · simp [hr, extendRow]
          · have hr' : ¬ newRowIndex S y + 1 = r + 1 := by omega
            simp [hr, extendRow]

/-- **Insertion adds one cell, in row `newRowIndex`.** -/
theorem length_rowAt_insert : ∀ (S : List (List ℕ)) (x k : ℕ),
    (rowAt (insert S x) k).length = (rowAt S k).length + (if k = newRowIndex S x then 1 else 0)
  | [], x, 0 => by simp [insert, newRowIndex]
  | [], x, k + 1 => by simp [insert, newRowIndex]
  | row :: S, x, k => by
      cases hb : (rowInsert row x).2 with
      | none =>
          simp only [insert, hb, newRowIndex]
          cases k with
          | zero => simp [rowInsert_length_none hb]
          | succ k => simp
      | some y =>
          simp only [insert, hb, newRowIndex]
          cases k with
          | zero => simp [rowInsert_length_some hb]
          | succ k =>
              simp only [rowAt_cons_succ]
              rw [length_rowAt_insert S y k]
              simp

/-! ## Cutting a sorted row at `j` and at `j + 1` -/

theorem rowsSorted_rowAt : ∀ (T : List (List ℕ)), RowsSorted T → ∀ k, (rowAt T k).Pairwise (· ≤ ·)
  | [], _, _ => by simp
  | r :: T, h, 0 => h r (List.mem_cons_self ..)
  | _ :: T, h, k + 1 => rowsSorted_rowAt T (fun r hr => h r (List.mem_cons_of_mem _ hr)) k

/-- A weakly increasing row's entries `< j + 1` are its entries `< j` followed by its `j`s. -/
theorem filter_lt_succ_eq (j : ℕ) : ∀ (r : List ℕ), r.Pairwise (· ≤ ·) →
    r.filter (· < j + 1) = r.filter (· < j) ++ r.filter (· = j)
  | [], _ => rfl
  | a :: r, hs => by
      have ih := filter_lt_succ_eq j r (List.pairwise_cons.mp hs).2
      rcases lt_trichotomy a j with h | h | h
      · simp [h, Nat.lt_succ_of_lt h, ne_of_lt h, ih]
      · subst h
        have hnil := filter_lt_eq_nil_of_sorted hs le_rfl
        have hge : ∀ b ∈ r, a ≤ b := (List.pairwise_cons.mp hs).1
        have hcongr : r.filter (· < a + 1) = r.filter (· = a) := by
          apply List.filter_congr
          intro b hb
          have := hge b hb
          simp only [decide_eq_decide]
          omega
        simp [hnil, hcongr]
      · have hge : ∀ b ∈ r, a ≤ b := (List.pairwise_cons.mp hs).1
        have h1 : r.filter (· < j + 1) = [] := by
          rw [List.filter_eq_nil_iff]; intro b hb; have := hge b hb; simp; omega
        have h2 : r.filter (· < j) = [] := by
          rw [List.filter_eq_nil_iff]; intro b hb; have := hge b hb; simp; omega
        have h3 : r.filter (· = j) = [] := by
          rw [List.filter_eq_nil_iff]; intro b hb; have := hge b hb; simp; omega
        have ha1 : ¬ a < j + 1 := by omega
        have ha2 : ¬ a < j := by omega
        have ha3 : a ≠ j := by omega
        simp [ha1, ha2, ha3, h1, h2, h3]

theorem mem_content_of_mem_rowAt : ∀ (T : List (List ℕ)) (k : ℕ) {a : ℕ},
    a ∈ rowAt T k → a ∈ content T
  | [], _, _, h => by simp at h
  | r :: T, 0, a, h => by
      rw [content_cons, Multiset.mem_add]
      exact Or.inl (Multiset.mem_coe.mpr (by simpa using h))
  | r :: T, k + 1, a, h => by
      rw [content_cons, Multiset.mem_add]
      exact Or.inr (mem_content_of_mem_rowAt T k h)

theorem nodup_rowAt : ∀ (T : List (List ℕ)), (content T).Nodup → ∀ k, (rowAt T k).Nodup
  | [], _, _ => by simp
  | r :: T, h, k => by
      rw [content_cons, Multiset.nodup_add] at h
      cases k with
      | zero => simpa using h.1
      | succ k => exact nodup_rowAt T h.2.1 k

/-- In a tableau with distinct entries, an entry lies in one row only. -/
theorem eq_of_mem_rowAt : ∀ (T : List (List ℕ)), (content T).Nodup → ∀ {a r k : ℕ},
    a ∈ rowAt T r → a ∈ rowAt T k → r = k
  | [], _, _, _, _, h, _ => by simp at h
  | row :: T, h, a, r, k, hr, hk => by
      rw [content_cons, Multiset.nodup_add] at h
      cases r with
      | zero =>
          cases k with
          | zero => rfl
          | succ k =>
              exact absurd (mem_content_of_mem_rowAt T k hk)
                (Multiset.disjoint_left.mp h.2.2 (by simpa using hr))
      | succ r =>
          cases k with
          | zero =>
              exact absurd (mem_content_of_mem_rowAt T r hr)
                (Multiset.disjoint_left.mp h.2.2 (by simpa using hk))
          | succ k => exact congrArg (· + 1) (eq_of_mem_rowAt T h.2.1 hr hk)

theorem filter_eq_singleton_of_nodup {j : ℕ} : ∀ (l : List ℕ), l.Nodup → j ∈ l →
    l.filter (· = j) = [j]
  | [], _, h => by simp at h
  | a :: l, hnd, h => by
      rw [List.nodup_cons] at hnd
      by_cases ha : a = j
      · subst ha
        have : l.filter (· = a) = [] := by
          rw [List.filter_eq_nil_iff]; intro b hb; simp; rintro rfl; exact hnd.1 hb
        simp [this]
      · have hj : j ∈ l := by
          rcases List.mem_cons.mp h with h | h
          · exact absurd h.symm ha
          · exact h
        simp [ha, filter_eq_singleton_of_nodup l hnd.2 hj]

/-! ## The local rule -/

theorem length_ite_singleton (p : Prop) [Decidable p] (a : ℕ) :
    (if p then [a] else []).length = if p then 1 else 0 := by
  split <;> rfl

/-- Length of row `k` of `T` cut at `j`. -/
def cutShape (T : List (List ℕ)) (j k : ℕ) : ℕ := ((rowAt T k).filter (· < j)).length

/-- **Fomin's local rule** for Schensted insertion. -/
def localRule (ρ μ ν : ℕ → ℕ) (b : Bool) : ℕ → ℕ
  | 0 => max (μ 0) (ν 0) + (if b then 1 else 0)
  | k + 1 => max (μ (k + 1)) (ν (k + 1)) + (min (μ k) (ν k) - ρ k)

/-- **The local rule is symmetric in its two middle corners.** -/
theorem localRule_comm (ρ μ ν : ℕ → ℕ) (b : Bool) (k : ℕ) :
    localRule ρ μ ν b k = localRule ρ ν μ b k := by
  cases k with
  | zero => simp [localRule, max_comm]
  | succ k => simp [localRule, max_comm, min_comm]

theorem localRule_two_boxes (ρ : ℕ → ℕ) (s r k : ℕ) :
    localRule ρ (fun k => ρ k + if k = s then 1 else 0) (fun k => ρ k + if k = r then 1 else 0)
      false k =
      ρ k + (if k = s then 1 else 0) + (if k = (if s = r then r + 1 else r) then 1 else 0) := by
  cases k with
  | zero =>
      simp only [localRule, Bool.false_eq_true, if_false, Nat.add_zero]
      by_cases h1 : s = r
      · subst h1; simp only [max_def, if_true]; split_ifs <;> simp_all
      · simp only [h1, if_false]; simp only [max_def]; split_ifs <;> omega
  | succ k =>
      simp only [localRule]
      by_cases h1 : s = r
      · subst h1; simp only [if_true]; simp only [max_def, min_def]; split_ifs <;> omega
      · simp only [h1, if_false]; simp only [max_def, min_def]; split_ifs <;> omega

theorem localRule_one_box (ρ : ℕ → ℕ) (s k : ℕ) :
    localRule ρ (fun k => ρ k + if k = s then 1 else 0) ρ false k =
      ρ k + (if k = s then 1 else 0) := by
  cases k with
  | zero => simp only [localRule, Bool.false_eq_true, if_false, Nat.add_zero, max_def]; split_ifs <;> omega
  | succ k => simp only [localRule, max_def, min_def]; split_ifs <;> omega

theorem cutShape_eq_length_map (T : List (List ℕ)) (j k : ℕ) :
    cutShape T j k = (rowAt (T.map (List.filter (· < j))) k).length := by
  rw [cutShape, rowAt_map _ (by simp)]

theorem allBelow_map_filter (T : List (List ℕ)) (j : ℕ) :
    AllBelow (T.map (List.filter (· < j))) j := by
  intro row hrow a ha
  obtain ⟨r, -, rfl⟩ := List.mem_map.mp hrow
  simpa using (List.mem_filter.mp ha).2

/-- **The local rule holds** for Schensted insertion into a tableau with weakly increasing rows
and distinct entries, of a letter not already in it. -/
theorem cutShape_insert_succ (T : List (List ℕ)) (hT : RowsSorted T) (hnd : (content T).Nodup)
    {x : ℕ} (hx : x ∉ content T) (j k : ℕ) :
    cutShape (insert T x) (j + 1) k =
      localRule (cutShape T j) (cutShape (insert T x) j) (cutShape T (j + 1)) (decide (x = j)) k := by
  set S := T.map (List.filter (· < j)) with hS
  set S' := T.map (List.filter (· < j + 1)) with hS'
  have hrowSorted : ∀ k, (rowAt T k).Pairwise (· ≤ ·) := rowsSorted_rowAt T hT
  have hsplit : ∀ k, rowAt S' k = rowAt S k ++ (rowAt T k).filter (· = j) := fun k => by
    rw [hS', hS, rowAt_map _ (by simp), rowAt_map _ (by simp)]
    exact filter_lt_succ_eq j _ (hrowSorted k)
  -- `ρ ≤ ν`, row by row
  have hρν : ∀ k, cutShape T j k ≤ cutShape T (j + 1) k := fun k => by
    rw [cutShape_eq_length_map, cutShape_eq_length_map, ← hS, ← hS', hsplit k, List.length_append]
    omega
  rcases lt_trichotomy j x with hjx | hjx | hjx
  · -- `x > j`: neither cut sees `x`
    have hμ : ∀ k, cutShape (insert T x) j k = cutShape T j k := fun k => by
      simp only [cutShape]; rw [insert_restrict_ge T (le_of_lt hjx) k]
    have hlam : ∀ k, cutShape (insert T x) (j + 1) k = cutShape T (j + 1) k := fun k => by
      simp only [cutShape]; rw [insert_restrict_ge T hjx k]
    have hbx : decide (x = j) = false := by simp; omega
    rw [hbx, hlam]
    cases k with
    | zero =>
        simp only [localRule, hμ, Bool.false_eq_true, if_false, Nat.add_zero]
        exact (max_eq_right (hρν 0)).symm
    | succ k =>
        simp only [localRule, hμ]
        rw [max_eq_right (hρν (k + 1)), min_eq_left (hρν k), Nat.sub_self]
        exact (Nat.add_zero _).symm
  · -- `x = j`
    obtain rfl : x = j := hjx.symm
    have hjT : ∀ k, (rowAt T k).filter (· = x) = [] := fun k => by
      rw [List.filter_eq_nil_iff]; intro b hb hbj
      have hbj' : b = x := by simpa using hbj
      exact hx (hbj' ▸ mem_content_of_mem_rowAt T k hb)
    have hμ : ∀ k, cutShape (insert T x) x k = cutShape T x k := fun k => by
      simp only [cutShape]; rw [insert_restrict_ge T le_rfl k]
    have hν : ∀ k, cutShape T (x + 1) k = cutShape T x k := fun k => by
      rw [cutShape_eq_length_map, cutShape_eq_length_map, ← hS, ← hS', hsplit k, hjT k,
        List.append_nil]
    have hlam : cutShape (insert T x) (x + 1) k = cutShape T x k + (if k = 0 then 1 else 0) := by
      simp only [cutShape]
      rw [insert_restrict_lt T hT (Nat.lt_succ_self x) k, ← hS',
        insert_rowAt_congr S' S (fun k => by rw [hsplit k, hjT k, List.append_nil]) x k,
        insert_eq_extendRow_zero S (allBelow_map_filter T x), rowAt_extendRow,
        List.length_append, hS, rowAt_map _ (by simp), length_ite_singleton]
    rw [hlam]
    cases k with
    | zero => simp [localRule, hμ, hν]
    | succ k => simp [localRule, hμ, hν]
  · -- `x < j`
    have hbx : decide (x = j) = false := by simp; omega
    rw [hbx]
    have hμ : ∀ k, cutShape (insert T x) j k =
        cutShape T j k + (if k = newRowIndex S x then 1 else 0) := fun k => by
      simp only [cutShape]
      rw [insert_restrict_lt T hT hjx k, ← hS, length_rowAt_insert, hS, rowAt_map _ (by simp)]
    by_cases hjT : j ∈ content T
    · -- `j` is in `T`, in row `r`
      obtain ⟨r, hr⟩ : ∃ r, j ∈ rowAt T r := by
        clear hS hS' hsplit hμ hρν hrowSorted
        induction T with
        | nil => simp at hjT
        | cons row T ih =>
            rw [content_cons, Multiset.mem_add] at hjT
            rcases hjT with h | h
            · exact ⟨0, by simpa using h⟩
            · rw [content_cons, Multiset.nodup_add] at hnd
              have hT' : RowsSorted T := fun r hr => hT r (List.mem_cons_of_mem _ hr)
              have hx' : x ∉ content T := fun h' => hx (by simp [content_cons, h'])
              obtain ⟨r, hr⟩ := ih hT' hnd.2.1 hx' h
              exact ⟨r + 1, by simpa using hr⟩
      have hjrow : ∀ k, (rowAt T k).filter (· = j) = if k = r then [j] else [] := fun k => by
        by_cases hk : k = r
        · subst hk; simp only [if_true]
          exact filter_eq_singleton_of_nodup _ (nodup_rowAt T hnd k) hr
        · simp only [hk, if_false]
          rw [List.filter_eq_nil_iff]; intro b hb hbj
          have hbj' : b = j := by simpa using hbj
          exact hk (eq_of_mem_rowAt T hnd (hbj' ▸ hb) hr)
      have hext : ∀ k, rowAt S' k = rowAt (extendRow S r j) k := fun k => by
        rw [hsplit k, hjrow k, rowAt_extendRow]
      have hν : ∀ k, cutShape T (j + 1) k = cutShape T j k + (if k = r then 1 else 0) := fun k => by
        rw [cutShape_eq_length_map, cutShape_eq_length_map, ← hS, ← hS', hsplit k, hjrow k,
          List.length_append]
        split_ifs <;> simp
      have hlam : cutShape (insert T x) (j + 1) k = cutShape T j k +
          (if k = newRowIndex S x then 1 else 0) +
          (if k = (if newRowIndex S x = r then r + 1 else r) then 1 else 0) := by
        simp only [cutShape]
        rw [insert_restrict_lt T hT (Nat.lt_succ_of_lt hjx) k, ← hS',
          insert_rowAt_congr S' (extendRow S r j) hext x k,
          insert_extendRow hjx S r (allBelow_map_filter T j), rowAt_extendRow,
          List.length_append, length_rowAt_insert, hS, rowAt_map _ (by simp), length_ite_singleton]
      rw [hlam, show cutShape (insert T x) j = _ from funext hμ,
        show cutShape T (j + 1) = _ from funext hν, localRule_two_boxes]
    · -- `j` is not in `T`
      have hjrow : ∀ k, (rowAt T k).filter (· = j) = [] := fun k => by
        rw [List.filter_eq_nil_iff]; intro b hb hbj
        have hbj' : b = j := by simpa using hbj
        exact hjT (hbj' ▸ mem_content_of_mem_rowAt T k hb)
      have hν : ∀ k, cutShape T (j + 1) k = cutShape T j k := fun k => by
        rw [cutShape_eq_length_map, cutShape_eq_length_map, ← hS, ← hS', hsplit k, hjrow k,
          List.append_nil]
      have hlam : cutShape (insert T x) (j + 1) k = cutShape (insert T x) j k := by
        simp only [cutShape]
        rw [insert_restrict_lt T hT (Nat.lt_succ_of_lt hjx) k, insert_restrict_lt T hT hjx k,
          ← hS', ← hS,
          insert_rowAt_congr S' S (fun k => by rw [hsplit k, hjrow k, List.append_nil]) x k]
      rw [hlam, show cutShape T (j + 1) = _ from funext hν,
        show cutShape (insert T x) j = _ from funext hμ, localRule_one_box]

end Schensted
